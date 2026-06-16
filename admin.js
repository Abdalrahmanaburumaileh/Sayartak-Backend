import express from "express";
import pgClient from "../db.js";
import { requireAdmin } from "../middleware/requireAdmin.js";

const router = express.Router();

router.use(requireAdmin);

router.get("/users", async (_req, res) => {
  try {
    const result = await pgClient.query(
      `SELECT id, full_name, email, role, status, created_at
       FROM users
       ORDER BY created_at DESC`
    );
    res.json({ users: result.rows });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});


router.put("/users/:id", async (req, res) => {
  try {
    const { role, status } = req.body;
    const result = await pgClient.query(
      `UPDATE users
       SET role = COALESCE($1, role),
           status = COALESCE($2, status)
       WHERE id = $3
       RETURNING id, full_name, email, role, status, created_at`,
      [role, status, req.params.id]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ message: "User not found" });
    }

    res.json({ user: result.rows[0] });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});


router.delete("/users/:id", async (req, res) => {
  try {
    if (parseInt(req.params.id) === req.adminUser.id) {
      return res.status(400).json({ message: "You cannot delete your own account" });
    }

    const result = await pgClient.query(
      "DELETE FROM users WHERE id = $1 RETURNING id",
      [req.params.id]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ message: "User not found" });
    }

    res.json({ message: "User deleted" });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

router.post("/cars", async (req, res) => {
  try {
    const { make, logoUrl, model, fuel, tag, imageUrl } = req.body;

    if (!make || !model || !fuel) {
      return res.status(400).json({
        message: "make, model, and fuel are required",
      });
    }

    let makeResult = await pgClient.query(
      "SELECT id FROM car_makes WHERE LOWER(name) = LOWER($1)",
      [make]
    );

    let makeId;

    if (makeResult.rows.length === 0) {
      makeResult = await pgClient.query(
        `INSERT INTO car_makes (name, logo_url)
         VALUES ($1, $2)
         RETURNING id`,
        [make, logoUrl || ""]
      );
      makeId = makeResult.rows[0].id;
    } else {
      makeId = makeResult.rows[0].id;
      if (logoUrl) {
        await pgClient.query(
          "UPDATE car_makes SET logo_url = $1 WHERE id = $2",
          [logoUrl, makeId]
        );
      }
    }

    const modelResult = await pgClient.query(
      `INSERT INTO car_models (make_id, name, fuel, tag, image_url)
       VALUES ($1, $2, $3, $4, $5)
       RETURNING id, name, fuel, tag, image_url`,
      [makeId, model, fuel, tag || "SEDAN", imageUrl || ""]
    );

    res.status(201).json({
      message: "Vehicle added to catalog",
      model: modelResult.rows[0],
    });
  } catch (err) {
    if (err.code === "23505") {
      return res.status(400).json({ message: "This model already exists for that make" });
    }
    res.status(500).json({ message: err.message });
  }
});

router.get("/cars", async (_req, res) => {
  try {
    const result = await pgClient.query(
      `SELECT cm.id, m.name AS make, m.logo_url, cm.name AS model,
              cm.fuel, cm.tag, cm.image_url, cm.created_at
       FROM car_models cm
       JOIN car_makes m ON m.id = cm.make_id
       ORDER BY m.name, cm.name`
    );
    res.json({ cars: result.rows });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

router.delete("/cars/:id", async (req, res) => {
  try {
    const result = await pgClient.query(
      "DELETE FROM car_models WHERE id = $1 RETURNING id",
      [req.params.id]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ message: "Car model not found" });
    }

    res.json({ message: "Car model deleted" });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

export default router;

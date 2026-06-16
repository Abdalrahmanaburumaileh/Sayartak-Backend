import express from "express";
import pgClient from "../db.js";

const router = express.Router();

// GET /api/profile/:userId
router.get("/:userId", async (req, res) => {
  try {
    const userResult = await pgClient.query(
      `SELECT id, full_name, email, phone, role, status, created_at
       FROM users WHERE id = $1`,
      [req.params.userId]
    );

    if (userResult.rows.length === 0) {
      return res.status(404).json({ message: "User not found" });
    }

    const vehiclesResult = await pgClient.query(
      "SELECT * FROM vehicles WHERE user_id = $1 ORDER BY created_at DESC",
      [req.params.userId]
    );

    res.json({
      user: userResult.rows[0],
      vehicles: vehiclesResult.rows,
    });
  } catch (err) {
    console.error("Profile error:", err.message);
    res.status(500).json({ message: err.message });
  }
});

// PUT /api/profile/:userId
router.put("/:userId", async (req, res) => {
  try {
    const { fullName, email, phone } = req.body;

    const result = await pgClient.query(
      `UPDATE users
       SET full_name = $1, email = $2, phone = COALESCE($3, phone)
       WHERE id = $4
       RETURNING id, full_name, email, phone, role, status, created_at`,
      [fullName, email, phone, req.params.userId]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ message: "User not found" });
    }

    res.json({ user: result.rows[0] });
  } catch (err) {
    console.error("Profile update error:", err.message);
    res.status(500).json({ message: err.message });
  }
});

export default router;

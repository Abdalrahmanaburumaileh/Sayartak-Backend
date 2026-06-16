import express from "express";
import pgClient from "../db.js";

const router = express.Router();

function sanitizeUser(user) {
  const { password, ...safeUser } = user;
  return safeUser;
}

// POST /api/register
router.post("/", async (req, res) => {
  const { fullName, email, password } = req.body;

  const exists = await pgClient.query(
    "SELECT id FROM users WHERE email = $1",
    [email]
  );
  if (exists.rows.length > 0) {
    return res.status(400).json({ message: "Email already registered" });
  }

  const result = await pgClient.query(
    `INSERT INTO users (full_name, email, password, role, status)
     VALUES ($1, $2, $3, 'driver', 'active')
     RETURNING *`,
    [fullName, email, password]
  );

  res.status(201).json({ user: sanitizeUser(result.rows[0]) });
});

export default router;

import express from "express";
import pgClient from "../db.js";

const router = express.Router();

function sanitizeUser(user) {
  const { password, ...safeUser } = user;
  return safeUser;
}

// POST /api/login
router.post("/", async (req, res) => {
  const { email, password } = req.body;

  const result = await pgClient.query(
    "SELECT * FROM users WHERE email = $1 AND password = $2",
    [email, password]
  );

  if (result.rows.length === 0) {
    return res.status(401).json({ message: "Invalid email or password" });
  }

  const user = result.rows[0];

  if (user.status === "inactive") {
    return res.status(403).json({ message: "Account is inactive" });
  }

  res.json({ user: sanitizeUser(user) });
});

export default router;

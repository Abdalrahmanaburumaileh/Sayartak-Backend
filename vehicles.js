import express from "express";
import pg from "pg";
import dotenv from "dotenv";
dotenv.config();

const router = express.Router();
const pgClient = new pg.Client(process.env.DATABASE_URL);
pgClient.connect();

// GET /api/vehicles?userId=1
router.get("/", async (req, res) => {
  const { userId } = req.query;
  const result = await pgClient.query(
    "SELECT * FROM vehicles WHERE user_id = $1 ORDER BY created_at DESC",
    [userId]
  );
  res.json({ vehicles: result.rows });
});

// GET /api/vehicles/:id
router.get("/:id", async (req, res) => {
  const result = await pgClient.query(
    "SELECT * FROM vehicles WHERE id = $1",
    [req.params.id]
  );
  if (result.rows.length === 0) {
    return res.status(404).json({ message: "Vehicle not found" });
  }
  res.json({ vehicle: result.rows[0] });
});

// POST /api/vehicles
router.post("/", async (req, res) => {
  const {
    userId,
    make,
    model,
    fuelType,
    year,
    mileage,
    color,
    lastOilChangeMileage,
    lastTireChange,
    lastBatteryCheck,
  } = req.body;

  // set all other user vehicles to inactive, new one is active
  await pgClient.query(
    "UPDATE vehicles SET is_active = false WHERE user_id = $1",
    [userId]
  );

  const result = await pgClient.query(
    `INSERT INTO vehicles 
     (user_id, make, model, fuel_type, year, mileage, color, last_oil_change_mileage, last_tire_change, last_battery_check, is_active)
     VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,true)
     RETURNING *`,
    [
      userId,
      make,
      model,
      fuelType,
      year,
      mileage || 0,
      color || "",
      lastOilChangeMileage ?? 0,
      lastTireChange || null,
      lastBatteryCheck || null,
    ]
  );

  res.status(201).json({ vehicle: result.rows[0] });
});

// PUT /api/vehicles/:id
router.put("/:id", async (req, res) => {
  const {
    year,
    mileage,
    color,
    lastOilChangeMileage,
    lastTireChange,
    lastBatteryCheck,
  } = req.body;

  const result = await pgClient.query(
    `UPDATE vehicles SET
      year = COALESCE($1, year),
      mileage = COALESCE($2, mileage),
      color = COALESCE($3, color),
      last_oil_change_mileage = COALESCE($4, last_oil_change_mileage),
      last_tire_change = COALESCE($5, last_tire_change),
      last_battery_check = COALESCE($6, last_battery_check)
     WHERE id = $7
     RETURNING *`,
    [year, mileage, color, lastOilChangeMileage, lastTireChange, lastBatteryCheck, req.params.id]
  );

  if (result.rows.length === 0) {
    return res.status(404).json({ message: "Vehicle not found" });
  }
  res.json({ vehicle: result.rows[0] });
});

// PUT /api/vehicles/:id/activate  (switch active car)
router.put("/:id/activate", async (req, res) => {
  const vehicle = await pgClient.query(
    "SELECT user_id FROM vehicles WHERE id = $1",
    [req.params.id]
  );
  if (vehicle.rows.length === 0) {
    return res.status(404).json({ message: "Vehicle not found" });
  }

  const userId = vehicle.rows[0].user_id;
  await pgClient.query(
    "UPDATE vehicles SET is_active = false WHERE user_id = $1",
    [userId]
  );
  const result = await pgClient.query(
    "UPDATE vehicles SET is_active = true WHERE id = $1 RETURNING *",
    [req.params.id]
  );
  res.json({ vehicle: result.rows[0] });
});

export default router;

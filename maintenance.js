import express from "express";
import pg from "pg";
import dotenv from "dotenv";
dotenv.config();

const router = express.Router();
const pgClient = new pg.Client(process.env.DATABASE_URL);
pgClient.connect();

// GET /api/maintenance?vehicleId=1
router.get("/", async (req, res) => {
  const { vehicleId } = req.query;
  const result = await pgClient.query(
    "SELECT * FROM maintenance_records WHERE vehicle_id = $1 ORDER BY service_date DESC",
    [vehicleId]
  );
  res.json({ records: result.rows });
});

// POST /api/maintenance
router.post("/", async (req, res) => {
  const { vehicleId, type, description, serviceDate, mileage } = req.body;

  const result = await pgClient.query(
    `INSERT INTO maintenance_records (vehicle_id, type, description, service_date, mileage)
     VALUES ($1, $2, $3, $4, $5) RETURNING *`,
    [vehicleId, type, description, serviceDate, mileage]
  );

  // auto-update vehicle based on service type
  if (type === "OIL CHANGE") {
    await pgClient.query(
      "UPDATE vehicles SET last_oil_change_mileage = $1 WHERE id = $2",
      [mileage, vehicleId]
    );
  }
  if (type === "TIRES") {
    await pgClient.query(
      "UPDATE vehicles SET last_tire_change = $1 WHERE id = $2",
      [serviceDate, vehicleId]
    );
  }
  if (type === "BATTERY") {
    await pgClient.query(
      "UPDATE vehicles SET last_battery_check = $1 WHERE id = $2",
      [serviceDate, vehicleId]
    );
  }

  res.status(201).json({ record: result.rows[0] });
});

// DELETE /api/maintenance/:id
router.delete("/:id", async (req, res) => {
  await pgClient.query("DELETE FROM maintenance_records WHERE id = $1", [
    req.params.id,
  ]);
  res.json({ message: "Record deleted" });
});

export default router;

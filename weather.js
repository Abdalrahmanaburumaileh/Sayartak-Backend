import express from "express";

const router = express.Router();

const CITY = "Amman";
const COUNTRY = "JO";

function buildMaintenanceTip(temp, condition) {
  if (temp <= 5) {
    return "Freezing temperatures detected. Check your antifreeze/coolant levels and tire pressure.";
  }
  if (temp >= 40) {
    return `Extreme heat detected (${temp}°C). Check your tire pressure as heat increases expansion.`;
  }
  if (condition.includes("rain") || condition.includes("drizzle")) {
    return "Rainy conditions ahead. Check your wiper blades and tire tread depth for safe driving.";
  }
  if (condition.includes("snow")) {
    return "Snow expected. Consider switching to winter tires and check your battery health.";
  }
  if (condition.includes("dust") || condition.includes("sand") || condition.includes("haze")) {
    return "Dusty or hazy conditions in Amman. Check your air filter and keep washer fluid topped up.";
  }
  return `Current temperature in Amman is ${temp}°C. Regular maintenance keeps your vehicle running smoothly.`;
}

router.get("/", async (_req, res) => {
  const apiKey = process.env.OPENWEATHER_API_KEY;

  if (!apiKey) {
    return res.json({
      city: CITY,
      temp: null,
      condition: "unavailable",
      tip: "Weather service is not configured. Add OPENWEATHER_API_KEY to your backend .env file.",
    });
  }

  try {
    const url = new URL("https://api.openweathermap.org/data/2.5/weather");
    url.searchParams.set("q", `${CITY},${COUNTRY}`);
    url.searchParams.set("units", "metric");
    url.searchParams.set("appid", apiKey);

    const response = await fetch(url);
    const data = await response.json();

    if (!response.ok) {
      throw new Error(data.message || "OpenWeatherMap request failed");
    }

    const temp = Math.round(data.main.temp);
    const condition = data.weather[0].description.toLowerCase();

    res.json({
      city: data.name || CITY,
      temp,
      condition,
      tip: buildMaintenanceTip(temp, condition),
    });
  } catch {
    res.json({
      city: CITY,
      temp: null,
      condition: "unknown",
      tip: "Could not load weather for Amman. Check your tire pressure and fluid levels regularly.",
    });
  }
});

export default router;

-- Run this in PostgreSQL to create all tables on a fresh database

CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    phone VARCHAR(20) DEFAULT '',
    role VARCHAR(20) DEFAULT 'driver',
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS car_makes (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    logo_url TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS car_models (
    id SERIAL PRIMARY KEY,
    make_id INTEGER NOT NULL REFERENCES car_makes(id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    fuel VARCHAR(20) NOT NULL CHECK (fuel IN ('gas', 'hybrid', 'electric')),
    tag VARCHAR(20) DEFAULT 'SEDAN',
    image_url TEXT DEFAULT '',
    created_at TIMESTAMP DEFAULT NOW(),
    UNIQUE (make_id, name)
);

CREATE TABLE IF NOT EXISTS vehicles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    make VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    fuel_type VARCHAR(20) NOT NULL,
    year INTEGER NOT NULL,
    mileage INTEGER DEFAULT 0,
    color VARCHAR(50) DEFAULT '',
    last_oil_change DATE,
    last_oil_change_mileage INTEGER DEFAULT 0,
    last_tire_change DATE,
    last_battery_check DATE,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS maintenance_records (
    id SERIAL PRIMARY KEY,
    vehicle_id INTEGER REFERENCES vehicles(id) ON DELETE CASCADE,
    type VARCHAR(50) NOT NULL,
    description VARCHAR(200) NOT NULL,
    service_date DATE NOT NULL,
    mileage INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Default admin account
-- Email: admin@sayartak.com
-- Password: admin123
INSERT INTO users (full_name, email, password, role, status)
SELECT 'Admin User', 'admin@sayartak.com', 'admin123', 'admin', 'active'
WHERE NOT EXISTS (
    SELECT 1 FROM users WHERE email = 'admin@sayartak.com'
);

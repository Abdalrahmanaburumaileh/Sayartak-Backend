-- ============================================================
-- Sayartak - Admin roles + car catalog tables
-- Run: npm run migrate:admin
-- ============================================================

ALTER TABLE users
ADD COLUMN IF NOT EXISTS phone VARCHAR(20) DEFAULT '';

ALTER TABLE users
ADD COLUMN IF NOT EXISTS created_at TIMESTAMP DEFAULT NOW();

ALTER TABLE users
ADD COLUMN IF NOT EXISTS role VARCHAR(20) DEFAULT 'driver';

ALTER TABLE users
ADD COLUMN IF NOT EXISTS status VARCHAR(20) DEFAULT 'active';

UPDATE users SET role = 'driver' WHERE role IS NULL;
UPDATE users SET status = 'active' WHERE status IS NULL;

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

-- Default admin account (change password after first login)
-- Email: admin@sayartak.com
-- Password: admin123
INSERT INTO users (full_name, email, password, role, status)
SELECT 'Admin User', 'admin@sayartak.com', 'admin123', 'admin', 'active'
WHERE NOT EXISTS (
    SELECT 1 FROM users WHERE email = 'admin@sayartak.com'
);

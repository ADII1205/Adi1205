-- Run against a fresh in-memory SQLite database.
CREATE TABLE parcels (
    id TEXT PRIMARY KEY,
    status TEXT NOT NULL CHECK (status IN ('created','dispatched','delivered','returned')),
    cod_paise INTEGER NOT NULL CHECK (cod_paise >= 0),
    shipping_paise INTEGER NOT NULL CHECK (shipping_paise >= 0)
);
INSERT INTO parcels VALUES
    ('DEMO-001','delivered',130000,13000),
    ('DEMO-002','returned',90000,13000),
    ('DEMO-003','dispatched',75000,10000);
CREATE VIEW dispatch_summary AS
SELECT status, COUNT(*) AS parcels,
       SUM(CASE WHEN status = 'delivered' THEN cod_paise ELSE 0 END) AS collected_paise,
       SUM(shipping_paise) AS shipping_paise
FROM parcels GROUP BY status;
SELECT * FROM dispatch_summary ORDER BY status;

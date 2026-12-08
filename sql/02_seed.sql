-- Seed data for the market table.
-- Run while connected to lab6, after 01_schema.sql:
--   psql -h localhost -U postgres -d lab6 -f sql/02_seed.sql

INSERT INTO market (id, name, address, city, rating) VALUES
    (1, 'Name A', 'Address A', 'City A', 5);

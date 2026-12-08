-- Schema for the lab6 database.
-- Run while connected to lab6:
--   psql -h localhost -U postgres -d lab6 -f sql/01_schema.sql

DROP TABLE IF EXISTS market;

CREATE TABLE market (
    id      INT,
    name    VARCHAR(50),
    address VARCHAR(50),
    city    VARCHAR(50),
    rating  INT,
    CONSTRAINT pk_market_id PRIMARY KEY (id)
);

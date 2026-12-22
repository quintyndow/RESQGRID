-- RESQGRID Clean Database Reset
-- Use this before re-running schema.sql and seed.sql for a fresh test environment.

DROP TABLE IF EXISTS incident_ai_analyses CASCADE;
DROP TABLE IF EXISTS incident_assignments CASCADE;
DROP TABLE IF EXISTS incidents CASCADE;
DROP TABLE IF EXISTS responders CASCADE;
DROP TABLE IF EXISTS users CASCADE;
# RESQGRID Local Database Setup (PostgreSQL 18)

Follow these steps to set up, seed, and verify the local PostgreSQL database for RESQGRID.

## Prerequisites
- **PostgreSQL 18** installed and running locally
- **pgAdmin 4** (or `psql` CLI)
- A local database created (e.g., `resqgrid_db`)

## Run Order
Execute the SQL scripts in your local database in this exact order:

1. **`schema.sql`**  
   Creates all 5 core tables (`users`, `responders`, `incidents`, `incident_assignments`, `incident_ai_analyses`), constraints, and relationships.

2. **`seed.sql`**  
   Inserts simulated test data (users, responders, 5 regional incidents, assignments, and AI analysis records).

3. **`test_db_validation.sql`**  
   Runs validation checks to confirm row counts, foreign key links, and data integrity.

4. **`queries.sql`** *(optional)*  
   Contains ready-to-use helper queries for the dashboard, incident status filtering, and GIS map integration.

## Resetting the Database
If you want to wipe all test data and start fresh before re-running `schema.sql` and `seed.sql`:

- Run **`reset_db.sql`**  
  This cleanly drops all 5 tables in reverse dependency order using `DROP TABLE IF EXISTS ... CASCADE`.

## Reference
- See **`TESTING.md`** for recorded validation test results.
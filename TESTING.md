# RESQGRID — Testing Documentation

This document covers the testing checklist for the **Database (`schema.sql`)** and **GIS Map (`map.html`)** components of RESQGRID.

---

## 1. Database Testing (`schema.sql`)

**Environment:** PostgreSQL (pgAdmin / psql)

- [ ] **Schema Creation:** Run `schema.sql` in a fresh database and confirm all tables, primary keys, and foreign keys are created without syntax errors.
- [ ] **Valid Inserts:** Insert sample records into each table (e.g., incidents, users/responders, assignments) and verify they save correctly.
- [ ] **Constraints & Validation:**
  - [ ] Confirm required (`NOT NULL`) fields reject empty inserts.
  - [ ] Confirm invalid enum/check values (e.g., unsupported priority or status) are rejected.
  - [ ] Confirm foreign key relationships reject references to non-existent IDs.
- [ ] **Queries:** Verify `SELECT` queries retrieve incident coordinates (`lat`, `lng`), priority, type, and status accurately.

---

## 2. GIS Map Testing (`map.html`)

**Environment:** VS Code **Live Server** extension (`http://127.0.0.1:5500/map.html`)  
> **Note:** Open `map.html` via **Live Server** (not by double-clicking the file directly). Opening via `file://` triggers a `403 Access blocked` error from OpenStreetMap's tile servers. Once integrated with the backend or deployed over `http://` / `https://`, tiles will load normally.

- [ ] **Map Rendering:** Open `map.html` with Live Server and verify the Shimla base map tiles load cleanly without `403` errors.
- [ ] **Controls:** Confirm zooming (`+` / `-`) and dragging/panning the map work smoothly.
- [ ] **Incident Pins:** Verify all 3 sample incident markers appear at the expected locations with correct priority colors:
  - **Critical:** Red (`#d90429`) — *Landslide Blocking Highway*
  - **High:** Orange (`#f77f00`) — *Road Flooding near Station*
  - **Medium:** Yellow (`#fcbf49`) — *Small Electrical Fire*
- [ ] **Popups:** Click each marker and confirm the popup displays the incident **Title**, **Type**, **Priority**, and **Status**.

---

## 3. Integration Readiness (Next Phase)

- [ ] Replace the hardcoded `incidents` array in `map.html` with live data fetched from the backend API connected to PostgreSQL.
- [ ] Re-verify marker rendering, popups, and error handling with dynamic database records.
## Database Validation Report (`schema.sql` & `seed.sql`)

**Date:** December 2026  
**Tool:** PostgreSQL 18 / pgAdmin 4  
**Files:** `schema.sql`, `seed.sql`, `test_db_validation.sql`

### Schema Audit Summary
Reviewed `schema.sql` against `API_SPECIFICATION.md`:
- Confirmed all 5 tables exist with correct relationships: `users`, `incidents`, `responders`, `incident_assignments`, and `incident_ai_analyses`.
- Confirmed `priority` uses `P1`, `P2`, `P3`, and `P4`.
- Confirmed `status` includes `reported`, `verified`, `assigned`, `in_progress`, `resolved`, `rejected`, and `cancelled`.
- Confirmed `reporter_id` is nullable for anonymous reporting (`ON DELETE SET NULL`).
- Confirmed `duplicate_of_incident_id` references `incidents(id)` for duplicate tracking.
- Confirmed `incident_assignments` uses `ON DELETE RESTRICT` to prevent accidental loss of assignment history.
- Confirmed coordinate `CHECK` constraints (`latitude` between -90 and 90, `longitude` between -180 and 180).

### Validation Test Results (`test_db_validation.sql`)

| Test Case | Description | Expected Behavior | Status |
| :--- | :--- | :--- | :--- |
| **Test 1** | Valid incident insertion | Row inserted and cleaned up (`id=6`) | **PASS** |
| **Test 2a** | Invalid latitude (`120.5 > 90`) | Rejected by `CHECK` constraint | **PASS** |
| **Test 2b** | Invalid longitude (`-200.0 < -180`) | Rejected by `CHECK` constraint | **PASS** |
| **Test 3** | Anonymous report (`reporter_id = NULL`) | Accepted cleanly (`id=9`) | **PASS** |
| **Test 4** | Duplicate FK (`duplicate_of_incident_id`) | Valid ID linked to `#1`; non-existent ID (`99999`) rejected by FK constraint | **PASS** |
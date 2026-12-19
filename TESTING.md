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
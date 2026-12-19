# RESQGRID — API Specification

**Version:** 1.0 (Initial Draft)  
**Backend:** Python + FastAPI  
**Base URL (local):** `http://localhost:8000`

## 1. Overview

This document defines how the RESQGRID frontend communicates with the backend.

The backend is responsible for receiving requests, validating information, interacting with the database, calling the integrated AI engine, and managing incident workflows.

The AI engine operates internally within the backend. It does not require a separate public API server.

## 2. General API Conventions

- API format: REST
- Data format: JSON
- HTTP methods: GET, POST, PATCH
- Responses should include meaningful HTTP status codes.
- Invalid requests should return clear error messages.
- Administrative actions must require appropriate authorization.

## 3. Incident APIs

### 3.1 Submit an Incident

**Endpoint:** `POST /api/incidents`

**Purpose:** Submit a new emergency report.

Example request:

```json
{
  "title": "Road flooding",
  "description": "Waterlogging reported near a residential area.",
  "latitude": 31.1048,
  "longitude": 77.1734,
  "photo_url": null
}
```

**Expected behavior:**
1. Validate the submitted information.
2. Store the original incident report.
3. Send the report for internal AI analysis.
4. Store the AI recommendations.
5. Return the incident information.

Anonymous reporting should be supported.

**Expected response:** `201 Created`

```json
{
  "id": 1,
  "title": "Road flooding",
  "status": "reported",
  "message": "Incident submitted successfully."
}
```

### 3.2 Retrieve All Incidents

**Endpoint:** `GET /api/incidents`

**Purpose:** Retrieve incidents for the authorized dashboard.

Optional query parameters:
- `status`
- `priority`
- `incident_type`

**Expected response:** `200 OK`

```json
{
  "incidents": [
    {
      "id": 1,
      "title": "Road flooding",
      "incident_type": "natural_disaster",
      "priority": "P1",
      "status": "reported",
      "latitude": 31.1048,
      "longitude": 77.1734
    }
  ]
}
```

### 3.3 Retrieve a Specific Incident

**Endpoint:** `GET /api/incidents/{incident_id}`

**Purpose:** Retrieve complete information about one incident.

**Expected responses:**
- `200 OK` — Incident found.
- `404 Not Found` — Incident does not exist.

### 3.4 Update Incident Status

**Endpoint:** `PATCH /api/incidents/{incident_id}/status`

**Purpose:** Update the status of an incident.

Example request:

```json
{
  "status": "in_progress"
}
```

Proposed statuses:

- `reported`
- `verified`
- `assigned

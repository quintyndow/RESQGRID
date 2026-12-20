# RESQGRID — API Specification

**Version:** 1.1  
**Status:** Initial Development Contract  
**Backend:** Python + FastAPI  
**API Style:** REST  
**Local Base URL:** `http://localhost:8000`

## 1. Overview

This document defines communication between the RESQGRID frontend and backend.

The backend handles:
- Receiving and validating incident reports.
- Communicating with the database.
- Calling the integrated AI engine.
- Managing incident verification and status.
- Managing response teams and assignments.
- Enforcing authentication and authorization.

The AI engine operates as an internal Python module within the backend. It does not run as a separate API server.

## 2. General API Conventions

- Request and response format: JSON.
- API prefix: `/api`.
- HTTP methods: GET, POST, PATCH.
- All timestamps should use ISO 8601 format with timezone information.
- Invalid requests must return meaningful error messages.
- Administrative and responder actions must require authorization.

## 3. Standardized Values

### 3.1 Incident Categories

- `medical_emergency`
- `fire_emergency`
- `road_accident`
- `crime_security`
- `natural_disaster`
- `rescue_emergency`
- `infrastructure_emergency`
- `other_unknown`

### 3.2 Priority Levels

| Priority | Meaning |
|---|---|
| P1 | Highest urgency |
| P2 | High urgency |
| P3 | Moderate urgency |
| P4 | Lower urgency |

These are prototype labels. Exact classification criteria remain subject to team agreement.

### 3.3 Incident Status

- `reported`
- `verified`
- `assigned`
- `in_progress`
- `resolved`
- `rejected`
- `cancelled`

Status changes must follow authorized workflow rules.

## 4. Incident APIs

### 4.1 Submit an Incident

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
1. Validate submitted information.
2. Store the original report.
3. Run internal AI analysis.
4. Store available AI recommendations separately.
5. Return the created incident.

Anonymous reporting should be supported.

If AI analysis fails, the original incident must remain stored and the response must indicate that AI analysis is pending or unavailable.

**Expected response:** `201 Created`

```json
{
  "id": 1,
  "title": "Road flooding",
  "status": "reported",
  "ai_analysis_status": "completed",
  "message": "Incident submitted successfully."
}
```

### 4.2 Retrieve All Incidents

**Endpoint:** `GET /api/incidents`

**Purpose:** Retrieve incidents for authorized dashboards.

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

### 4.3 Retrieve a Specific Incident

**Endpoint:** `GET /api/incidents/{incident_id}`

**Purpose:** Retrieve complete information about an incident.

Responses:
- `200 OK` — Incident found.
- `404 Not Found` — Incident does not exist.

### 4.4 Verify or Reject an Incident

**Endpoint:** `PATCH /api/incidents/{incident_id}/verification`

**Purpose:** Allow an authorized administrator to review an incident.

Example request:

```json
{
  "decision": "verified",
  "notes": "Reviewed by administrator."
}
```

Possible decisions:
- `verified`
- `rejected`

The backend updates the incident status accordingly.

AI recommendations must never automatically verify or reject an incident.

### 4.5 Update Incident Status

**Endpoint:** `PATCH /api/incidents/{incident_id}/status`

**Purpose:** Allow authorized users to update incident status according to their permissions.

Example request:

```json
{
  "status": "resolved"
}
```

Possible statuses are defined in Section 3.3.

The backend must validate whether the requested transition is allowed.

## 5. Response Team APIs

### 5.1 Retrieve Response Teams

**Endpoint:** `GET /api/teams`

**Purpose:** Retrieve response team information.

Example response:

```json
{
  "teams": [
    {
      "id": 1,
      "name": "Medical Response Team",
      "specialty": "medical",
      "status": "available"
    }
  ]
}
```

### 5.2 Assign a Team to an Incident

**Endpoint:** `POST /api/incidents/{incident_id}/assignments`

**Purpose:** Allow an authorized administrator to assign a response team.

Example request:

```json
{
  "team_id": 1,
  "notes": "Simulated assignment for prototype demonstration."
}
```

The backend should validate the incident and team before creating the assignment.

### 5.3 Update Team Progress

**Endpoint:** `PATCH /api/assignments/{assignment_id}/progress`

**Purpose:** Allow an authorized responder assigned to an incident to update its progress.

Example request:

```json
{
  "status": "in_progress",
  "notes": "Team progress updated."
}
```

The backend must verify that the responder belongs to the relevant assignment.

## 6. AI Integration

The AI engine is an internal Python module called by FastAPI.

### Expected AI Output

```json
{
  "category": "natural_disaster",
  "priority": "P1",
  "confidence": 0.91,
  "summary": "Flooding reported near a residential area.",
  "duplicate_candidate": false,
  "requires_human_review": true
}
```

### Backend Responsibilities

- Send the incident description to the AI module.
- Receive structured AI recommendations.
- Store AI output separately from the original report.
- Preserve the original citizen-submitted information.
- Flag uncertain results for human review.
- Retain possible duplicate references when available.

AI recommendations are advisory and must not trigger autonomous dispatch.

## 7. Error Handling

### Standard HTTP Status Codes

| Code | Meaning |
|---|---|
| 200 | Request successful |
| 201 | Resource created |
| 400 | Invalid request |
| 401 | Authentication required |
| 403 | Permission denied |
| 404 | Resource not found |
| 422 | Validation error |
| 500 | Internal server error |
| 503 | Required service temporarily unavailable |

### Standard Error Response

```json
{
  "detail": "Incident not found."
}
```

Errors should not expose passwords, secret keys, or internal system details.

## 8. Security Requirements

- Administrative endpoints require authentication.
- Responder access must be restricted to authorized assignments.
- Passwords must never be stored in plain text.
- Citizen-submitted data must be validated.
- Sensitive information must not be exposed through public endpoints.
- Authorization must be checked by the backend, not only the frontend.
- AI output must be treated as unverified recommendations.

## 9. MVP Implementation Priority

### Phase 1 — Core Incident Workflow
1. Submit incident.
2. Retrieve incidents.
3. Retrieve individual incident.
4. Display incidents on the map.

### Phase 2 — Administrative Workflow
5. Verify or reject incidents.
6. Update incident status.
7. Retrieve response teams.
8. Assign response teams.

### Phase 3 — AI and Responder Integration
9. Integrate AI analysis.
10. Display AI recommendations.
11. Demonstrate simulated responder progress.

## 10. Pending Decisions

The following details require team confirmation:

- Authentication mechanism.
- Final request and response schemas.
- Pagination requirements.
- Photo upload mechanism.
- AI analysis retry and failure handling.
- Duplicate incident relationship format.
- Final authorization rules.
- Whether incident history will be stored in a separate table.

## 11. Prototype Scope

All demonstrations will use simulated emergency reports and simulated team assignments.

This specification describes a development prototype and is not intended for real-world emergency dispatch.

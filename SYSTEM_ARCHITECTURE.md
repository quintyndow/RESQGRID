# RESQGRID — System Architecture

## 1. Overview

RESQGRID is an AI-assisted Emergency Response Coordination System designed to collect emergency reports, analyze incidents, support administrative decision-making, and coordinate response teams.

The system uses a frontend, a FastAPI backend, an integrated AI engine, and a PostgreSQL database.

## 2. Architecture Components

### 2.1 Frontend
**Technology:** React, Tailwind CSS, Leaflet

Responsibilities:
- Citizen emergency report submission.
- Admin dashboard for incident monitoring.
- Incident visualization on an interactive map.
- Response team interface.
- Display incident status and updates.

### 2.2 Backend
**Technology:** Python, FastAPI

Responsibilities:
- Receive and validate incident reports.
- Handle communication between frontend, AI engine, and database.
- Manage incident records and status changes.
- Handle authentication and role-based access.
- Support administrative verification and team assignments.

### 2.3 Integrated AI Engine
**Technology:** Python NLP and machine-learning components

The AI engine will operate as an internal module of the FastAPI backend, not as a separate server.

Responsibilities:
- Classify emergency reports.
- Recommend incident priority.
- Identify possible duplicate reports.
- Generate concise incident summaries.
- Return confidence information and flag uncertain results.

AI output is advisory. Human administrators retain authority over incident verification and team assignment.

### 2.4 Database
**Technology:** PostgreSQL

Responsibilities:
- Store incident reports.
- Store user and responder information.
- Maintain response team records.
- Store team assignments.
- Maintain incident status and relevant history.

PostGIS support can be added for advanced geographical queries if required.

### 2.5 Mapping System
**Technology:** Leaflet and OpenStreetMap

Responsibilities:
- Display incident locations.
- Represent incidents using map markers.
- Visually distinguish incidents by priority.
- Display incident information through map popups.

## 3. High-Level Architecture

Citizen, Admin and Response Team interfaces communicate with the FastAPI backend.

The backend communicates with the integrated AI module and PostgreSQL database.

The backend supplies incident data to the frontend, which displays the information through dashboards and the interactive map.

## 4. Incident Processing Workflow

1. A citizen submits an emergency report.
2. The frontend sends the report to the backend.
3. The backend validates the submitted information.
4. The backend stores the original report.
5. The integrated AI engine analyzes the report.
6. AI recommendations are returned to the backend and stored.
7. An administrator reviews and verifies the incident.
8. Verified incidents are displayed on the monitoring dashboard and map.
9. An authorized administrator may assign a response team.
10. The team updates its assigned incident status.

## 5. Technology Stack

| Layer | Technology |
|---|---|
| Frontend | React |
| UI Styling | Tailwind CSS |
| Backend | Python, FastAPI |
| AI Engine | Python NLP / ML |
| Database | PostgreSQL |
| Mapping | Leaflet, OpenStreetMap |
| Version Control | Git, GitHub |

## 6. Safety and Reliability Principles

- AI recommendations must not be treated as verified emergency information.
- Human administrators must review incidents before operational decisions.
- AI must never independently dispatch response teams.
- Backend validation must be applied to submitted data.
- Access to administrative functions must be restricted.
- The prototype will use simulated emergency data and is not intended for real-world emergency dispatch.

## 7. Future Improvements

- Real-time incident updates.
- Advanced geospatial analysis.
- Improved duplicate detection.
- More detailed response-team tracking.
- Integration with authorized emergency-service systems,

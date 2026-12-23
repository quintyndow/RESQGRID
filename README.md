# RESQGRID
### AI-Powered Emergency Response Coordination System

RESQGRID is an AI-assisted emergency response coordination platform designed to improve how emergency incidents are reported, analyzed, monitored, and managed.

The platform aims to connect citizens, administrators, and emergency responders through a centralized system, helping organize incident information and support faster, better-informed response decisions.

---

## 1. The Problem

During emergencies, information can be fragmented across multiple communication channels. Reports may contain incomplete details, duplicate information, or unclear urgency.

This makes it difficult for response teams to organize incidents and prioritize their work.

## 2. Our Solution

RESQGRID provides a centralized emergency reporting and coordination platform.

Its proposed AI-assisted capabilities include:

- Incident classification.
- Priority recommendations.
- Duplicate incident detection.
- Emergency report summarization.
- Centralized incident monitoring.
- Responder assignment and status tracking.

AI recommendations are intended to support human decision-making. Final verification and response decisions remain with authorized personnel.

## 3. Core Features

| Feature | Description |
|---|---|
| Citizen Reporting | Submit emergency reports with descriptions and location details. |
| Incident Dashboard | View and monitor reported incidents. |
| Interactive Map | Display incidents geographically. |
| Priority Assessment | Support incident prioritization. |
| AI Analysis | Assist with classification, summaries and duplicate detection. |
| Responder Coordination | Support assignment and progress tracking. |
| Incident Management | Track incident status throughout its lifecycle. |

## 4. Technology Stack

**Frontend**
- React
- JavaScript
- Tailwind CSS
- Leaflet

**Backend**
- Python
- FastAPI
- SQLAlchemy
- Uvicorn

**Database**
- PostgreSQL
- Supabase
- Psycopg

**AI / Machine Learning**
- Python-based AI processing modules (development and integration in progress).

## 5. Project Architecture

```text
RESQGRID
│
├── frontend/
│   └── React citizen interface
│
├── backend/
│   └── FastAPI application
│
├── ai-engine/
│   └── AI processing modules
│
├── database/
│   └── Database resources
│
├── docs/
│   └── Project

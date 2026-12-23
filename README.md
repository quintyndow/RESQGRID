AI-Powered Emergency Response Coordination System

RESQGRID is an AI-assisted emergency response coordination platform designed to improve how emergency incidents are reported, analyzed, monitored, and managed.

The platform connects citizens, administrators, and emergency responders through a centralized system, helping organize incident information and support faster, better-informed response decisions.

1. The Problem

During emergencies, information can be fragmented across multiple communication channels. Reports may contain incomplete details, duplicate information, or unclear urgency.

This makes it difficult for response teams to organize incidents and prioritize their work.

2. Our Solution

RESQGRID provides a centralized emergency reporting and coordination platform.

Its AI-assisted capabilities are designed to include:

Incident classification.

Priority recommendations.

Duplicate incident detection.

Emergency report summarization.

Centralized incident monitoring.

Responder assignment and status tracking.

AI recommendations support human decision-making. Final verification and response decisions remain with authorized personnel.

3. Core Features

Feature

Description

Citizen Reporting

Submit emergency reports with descriptions and location details.

Incident Dashboard

View and monitor reported incidents.

Interactive Map

Display incidents geographically.

Priority Assessment

Support incident prioritization.

AI Analysis

Assist with classification, summaries and duplicate detection.

Responder Coordination

Support assignment and progress tracking.

Incident Management

Track incident status throughout its lifecycle.

Features are subject to implementation and integration status in the current prototype.

4. Technology Stack

Frontend

React

JavaScript

Tailwind CSS

Leaflet

Backend

Python

FastAPI

SQLAlchemy

Uvicorn

Database

PostgreSQL

Supabase

Psycopg

AI / Machine Learning

Python-based AI processing modules — development and integration in progress.

5. Project Architecture

RESQGRID/
│
├── backend/
│   ├── app/
│   │   ├── api/
│   │   │   ├── __init__.py
│   │   │   └── incidents.py
│   │   ├── models/
│   │   │   ├── __init__.py
│   │   │   ├── incident.py
│   │   │   ├── incident_ai_analysis.py
│   │   │   ├── incident_assignment.py
│   │   │   ├── responder.py
│   │   │   └── user.py
│   │   ├── schemas/
│   │   │   └── incident.py
│   │   ├── __init__.py
│   │   └── database.py
│   ├── .env.example
│   ├── main.py
│   └── requirements.txt
│
├── frontend/
│   ├── src/
│   │   ├── services/
│   │   │   └── api.js
│   │   ├── App.jsx
│   │   ├── index.css
│   │   └── main.jsx
│   ├── package.json
│   └── index.html
│
├── docs/
│
├── schema.sql
├── seed.sql
├── queries.sql
├── map.html
└── README.md

6. Database Design

The PostgreSQL database is designed around five primary tables:

users – Stores user information and roles.

incidents – Stores emergency incident reports.

responders – Stores responder information and availability.

incident_assignments – Tracks incident assignments.

incident_ai_analyses – Stores AI-generated analysis results.

Refer to schema.sql, seed.sql, and the documentation in docs/ for database details.

7. Running the Project Locally

Prerequisites

Python 3

Node.js and npm

PostgreSQL database access

Git

Step 1: Clone the repository

git clone https://github.com/quintyndow/RESQGRID.git
cd RESQGRID

Step 2: Configure the backend

cd backend
py -m venv .venv

Activate the virtual environment on Windows:

.venv\Scripts\Activate.ps1

Install dependencies:

py -m pip install -r requirements.txt

Create a local .env file using .env.example as a reference.

Configure the database connection using the appropriate Supabase PostgreSQL connection details. Never commit actual credentials.

Step 3: Start the backend

py -m uvicorn main:app --reload

Backend address:

http://localhost:8000/

API documentation:

http://localhost:8000/docs

Step 4: Start the frontend

Open a separate terminal:

cd frontend
npm install
npm run dev

The frontend development server normally runs at:

http://localhost:5173/

Step 5: Open the interactive map

Open map.html using a local static server such as VS Code Live Server.

The map is designed to retrieve incident information from the backend API.

8. API Overview

The incident API currently includes these implemented routes:

Method

Endpoint

Purpose

POST

/api/incidents/

Submit an incident

GET

/api/incidents/

Retrieve incidents

GET

/api/incidents/{incident_id}

Retrieve a specific incident

Additional endpoints and integration are part of ongoing development.

9. Safety and Human Oversight

RESQGRID is designed as a decision-support platform.

AI recommendations should not replace human verification.

Emergency reports should be reviewed by authorized personnel.

Missing information should not automatically imply low priority.

The prototype uses simulated scenarios for demonstration and testing.

RESQGRID is not a replacement for official emergency services.

10. Current Development Status

RESQGRID is an evolving prototype.

The repository contains the React frontend, FastAPI backend, database resources, interactive map, and project documentation.

AI integration, end-to-end testing, and deployment remain part of the development process. Features should be considered operational only after successful integration and testing.

11. Team

INCEPTRIX Hackathon Project

Developed collaboratively by:

Ajitesh Prakash

Shreyansh

Vishvakirti

Shivika

Riddhima

12. Project Vision

Our vision is to build a more organized, intelligent, and coordinated emergency response ecosystem where reliable information helps people make better decisions when every moment matters.

RESQGRID — Connecting Reports. Coordinating Responses. Supporting Communities.

# RESQGRID
### AI-Powered Emergency Response Coordination System

RESQGRID is an AI-assisted platform designed to improve emergency reporting, incident monitoring, and response coordination.

## Key Features
- Citizen emergency reporting.
- Interactive incident map.
- Incident monitoring dashboard.
- AI-assisted incident classification and prioritization.
- Duplicate report detection.
- Responder coordination.

## Technology Stack
- **Frontend:** React, JavaScript, Tailwind CSS
- **Backend:** Python, FastAPI, SQLAlchemy
- **Database:** PostgreSQL, Supabase
- **Maps:** Leaflet
- **AI:** Python-based processing modules (in development).

## Project Structure

```text
RESQGRID/
├── frontend/
├── backend/
├── docs/
├── schema.sql
├── seed.sql
├── queries.sql
├── map.html
└── README.md
```

## Run Locally

**Backend:**
```bash
cd backend
py -m pip install -r requirements.txt
py -m uvicorn main:app --reload
```

**Frontend:**
```bash
cd frontend
npm install
npm run dev
```

- Frontend: `http://localhost:5173`
- Backend: `http://localhost:8000`
- API Docs: `http://localhost:8000/docs`

Configure database credentials in a local `.env` file. Never commit secrets.

## Team — INCEPTRIX Hackathon
- Ajitesh Prakash
- Shreyansh
- Vishvakirti
- Shivika
- Riddhima

**RESQGRID — Connecting Reports. Coordinating Responses. Supporting Communities.**

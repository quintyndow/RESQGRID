from fastapi import APIRouter, HTTPException
from datetime import datetime, timezone
from uuid import uuid4

from app.schemas.incident import IncidentCreate, IncidentResponse

router = APIRouter()

# Temporary storage for prototype testing
incidents_db = []


@router.post("/", response_model=IncidentResponse, status_code=201)
def create_incident(incident: IncidentCreate):
    new_incident = IncidentResponse(
        incident_id=f"INC-{uuid4().hex[:8].upper()}",
        description=incident.description,
        latitude=incident.latitude,
        longitude=incident.longitude,
        incident_type=incident.incident_type,
        status="reported",
        created_at=datetime.now(timezone.utc)
    )

    incidents_db.append(new_incident)
    return new_incident


@router.get("/", response_model=list[IncidentResponse])
def get_incidents():
    return incidents_db


@router.get("/{incident_id}", response_model=IncidentResponse)
def get_incident(incident_id: str):
    for incident in incidents_db:
        if incident.incident_id == incident_id:
            return incident

    raise HTTPException(
        status_code=404,
        detail="Incident not found"
    )

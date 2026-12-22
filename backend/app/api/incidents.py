from datetime import datetime, timezone
from uuid import uuid4

from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session

from app.database import get_db
from app.models.incident import Incident
from app.schemas.incident import IncidentCreate, IncidentResponse


router = APIRouter()


def format_incident(incident: Incident) -> IncidentResponse:
    return IncidentResponse(
        incident_id=incident.incident_id,
        description=incident.description,
        latitude=incident.latitude,
        longitude=incident.longitude,
        incident_type=incident.incident_type,
        status=incident.status,
        created_at=incident.created_at
    )


@router.post("/", response_model=IncidentResponse, status_code=201)
def create_incident(
    incident: IncidentCreate,
    db: Session = Depends(get_db)
):
    new_incident = Incident(
        incident_id=f"INC-{uuid4().hex[:8].upper()}",
        description=incident.description,
        latitude=incident.latitude,
        longitude=incident.longitude,
        incident_type=incident.incident_type,
        status="reported"
    )

    db.add(new_incident)
    db.commit()
    db.refresh(new_incident)

    return format_incident(new_incident)


@router.get("/", response_model=list[IncidentResponse])
def get_incidents(db: Session = Depends(get_db)):
    incidents = (
        db.query(Incident)
        .order_by(Incident.created_at.desc())
        .all()
    )

    return [format_incident(incident) for incident in incidents]


@router.get("/{incident_id}", response_model=IncidentResponse)
def get_incident(
    incident_id: str,
    db: Session = Depends(get_db)
):
    incident = (
        db.query(Incident)
        .filter(Incident.incident_id == incident_id)
        .first()
    )

    if incident is None:
        raise HTTPException(
            status_code=404,
            detail="Incident not found"
        )

    return format_incident(incident)

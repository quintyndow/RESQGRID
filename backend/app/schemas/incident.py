
from datetime import datetime
from typing import Optional, Literal

from pydantic import BaseModel, Field


class IncidentCreate(BaseModel):
    description: str = Field(min_length=10, max_length=2000)
    latitude: float = Field(ge=-90, le=90)
    longitude: float = Field(ge=-180, le=180)
    incident_type: Optional[str] = None


class IncidentResponse(BaseModel):
    incident_id: str
    description: str
    latitude: float
    longitude: float
    incident_type: Optional[str] = None
    priority: Optional[Literal["P1", "P2", "P3", "P4"]] = None
    status: Literal[
        "reported",
        "verified",
        "assigned",
        "in_progress",
        "resolved",
        "rejected",
        "cancelled"
    ]
    created_at: datetime

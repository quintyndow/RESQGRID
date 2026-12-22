
from sqlalchemy import (
    Column,
    String,
    Float,
    DateTime,
    Integer,
    ForeignKey,
    CheckConstraint,
    Index,
)
from sqlalchemy.sql import func

from app.database import Base


class Incident(Base):
    __tablename__ = "incidents"

    __table_args__ = (
        CheckConstraint(
            "latitude BETWEEN -90 AND 90",
            name="check_incident_latitude"
        ),
        CheckConstraint(
            "longitude BETWEEN -180 AND 180",
            name="check_incident_longitude"
        ),
        CheckConstraint(
            "priority IN ('P1', 'P2', 'P3', 'P4')",
            name="check_incident_priority"
        ),
        CheckConstraint(
            "status IN ('reported', 'verified', 'assigned', "
            "'in_progress', 'resolved', 'rejected', 'cancelled')",
            name="check_incident_status"
        ),
        Index("idx_incidents_status", "status"),
        Index("idx_incidents_created_at", "created_at"),
    )

    incident_id = Column(String(20), primary_key=True)

    description = Column(String(2000), nullable=False)

    latitude = Column(Float, nullable=False)
    longitude = Column(Float, nullable=False)

    incident_type = Column(String(50), nullable=True)

    priority = Column(String(2), nullable=True)

    status = Column(
        String(30),
        nullable=False,
        default="reported",
        server_default="reported"
    )

    reporter_id = Column(
        Integer,
        ForeignKey("users.id", ondelete="SET NULL"),
        nullable=True
    )

    duplicate_of_incident_id = Column(
        String(20),
        ForeignKey(
            "incidents.incident_id",
            ondelete="SET NULL"
        ),
        nullable=True
    )

    verification_notes = Column(String, nullable=True)

    created_at = Column(
        DateTime(timezone=True),
        nullable=False,
        server_default=func.now()
    )

    updated_at = Column(
        DateTime(timezone=True),
        nullable=False,
        server_default=func.now(),
        onupdate=func.now()
    )

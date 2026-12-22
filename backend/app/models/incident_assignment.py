from sqlalchemy import (
    Column,
    Integer,
    String,
    DateTime,
    ForeignKey,
    CheckConstraint,
)

from sqlalchemy.sql import func

from app.database import Base


class IncidentAssignment(Base):
    __tablename__ = "incident_assignments"

    __table_args__ = (
        CheckConstraint(
            "assignment_status IN "
            "('assigned', 'en_route', 'on_scene', 'completed', 'cancelled')",
            name="check_assignment_status"
        ),
    )

    id = Column(Integer, primary_key=True)

    incident_id = Column(
        String(20),
        ForeignKey("incidents.incident_id", ondelete="RESTRICT"),
        nullable=False
    )

    responder_id = Column(
        Integer,
        ForeignKey("responders.id", ondelete="RESTRICT"),
        nullable=False
    )

    assignment_status = Column(
        String(30),
        nullable=False,
        default="assigned",
        server_default="assigned"
    )

    progress_notes = Column(String, nullable=True)

    assigned_at = Column(
        DateTime(timezone=True),
        server_default=func.now()
    )

    updated_at = Column(
        DateTime(timezone=True),
        server_default=func.now(),
        onupdate=func.now()
    )

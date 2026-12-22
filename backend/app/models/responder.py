from sqlalchemy import (
    Column,
    Integer,
    String,
    Float,
    DateTime,
    ForeignKey,
    CheckConstraint,
)

from sqlalchemy.sql import func

from app.database import Base


class Responder(Base):
    __tablename__ = "responders"

    __table_args__ = (
        CheckConstraint(
            "availability_status IN ('available', 'busy', 'offline')",
            name="check_responder_availability"
        ),
        CheckConstraint(
            "current_latitude BETWEEN -90 AND 90",
            name="check_responder_latitude"
        ),
        CheckConstraint(
            "current_longitude BETWEEN -180 AND 180",
            name="check_responder_longitude"
        ),
    )

    id = Column(Integer, primary_key=True)
    user_id = Column(
        Integer,
        ForeignKey("users.id", ondelete="CASCADE"),
        unique=True,
        nullable=False
    )
    unit_name = Column(String(100), nullable=True)
    availability_status = Column(
        String(30),
        nullable=False,
        default="available",
        server_default="available"
    )
    current_latitude = Column(Float, nullable=True)
    current_longitude = Column(Float, nullable=True)
    updated_at = Column(
        DateTime(timezone=True),
        server_default=func.now()
    )

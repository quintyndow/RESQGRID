from sqlalchemy import (
    Column,
    Integer,
    String,
    Text,
    DateTime,
    ForeignKey,
    Boolean,
    Numeric,
    CheckConstraint,
)

from sqlalchemy.sql import func

from app.database import Base


class IncidentAIAnalysis(Base):
    __tablename__ = "incident_ai_analyses"

    __table_args__ = (
        CheckConstraint(
            "suggested_priority IN ('P1', 'P2', 'P3', 'P4')",
            name="check_ai_suggested_priority"
        ),
        CheckConstraint(
            "confidence_score BETWEEN 0 AND 1",
            name="check_ai_confidence_score"
        ),
        CheckConstraint(
            "analysis_status IN ('pending', 'completed', 'failed')",
            name="check_ai_analysis_status"
        ),
    )

    id = Column(Integer, primary_key=True)

    incident_id = Column(
        String(20),
        ForeignKey("incidents.incident_id", ondelete="CASCADE"),
        nullable=False
    )

    summary = Column(Text, nullable=True)
    recommended_action = Column(Text, nullable=True)
    suggested_category = Column(String(50), nullable=True)
    suggested_priority = Column(String(2), nullable=True)

    confidence_score = Column(Numeric(4, 3), nullable=True)

    duplicate_candidate = Column(
        Boolean,
        nullable=False,
        default=False,
        server_default="false"
    )

    analysis_status = Column(
        String(30),
        nullable=False,
        default="pending",
        server_default="pending"
    )

    created_at = Column(
        DateTime(timezone=True),
        server_default=func.now()
    )

    updated_at = Column(
        DateTime(timezone=True),
        server_default=func.now(),
        onupdate=func.now()
    )

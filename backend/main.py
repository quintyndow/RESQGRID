from fastapi import FastAPI

from app.database import Base, engine
from app.models import User, Incident

app = FastAPI(
    title="RESQGRID API",
    description="AI-assisted Emergency Response Coordination System",
    version="1.0.0"
)


@app.on_event("startup")
def startup():
    if engine is not None:
        Base.metadata.create_all(bind=engine)


app.include_router(
    __import__("app.api.incidents", fromlist=["router"]).router,
    prefix="/api/incidents",
    tags=["Incidents"]
)


@app.get("/")
def root():
    return {
        "message": "RESQGRID API is running",
        "status": "online"
    }


@app.get("/health")
def health_check():
    return {"status": "healthy"}

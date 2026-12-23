
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.database import Base, engine
from app import models
from app.api.incidents import router as incidents_router


app = FastAPI(
    title="RESQGRID API",
    description="AI-assisted Emergency Response Coordination System",
    version="1.0.0"
)


# Allow the frontend map to communicate with the backend
app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://127.0.0.1:5500",
        "http://localhost:5500"
    ],
    allow_methods=["GET", "POST"],
    allow_headers=["*"],
)


@app.on_event("startup")
def startup():
    if engine is not None:
        Base.metadata.create_all(bind=engine)


app.include_router(
    incidents_router,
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


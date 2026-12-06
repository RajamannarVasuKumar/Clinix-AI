"""
Clinix-AI Backend - Production Entry Point.

Stack: Python + FastAPI
Frontend: Dart (Flutter) + HTML (web-demo/index.html - untouched)

Run:
    pip install -r requirements.txt
    uvicorn app:app --reload --port 8000

Docs: http://localhost:8000/docs
Test: http://localhost:8000/api/hospitals?city=bengaluru
"""

import logging
from datetime import datetime

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware

from src.models import (
    BookingRequest,
    BookingResponse,
    TriageRequest,
    TriageResponse,
)
from src.triage_service import triage_message
from src.hospitals import get_hospitals, get_supported_cities

# Logger - Google SDE always logs, never uses print()
logger = logging.getLogger("clinix-ai")
logging.basicConfig(level=logging.INFO)

app = FastAPI(
    title="Clinix-AI API",
    description="AI Health Assistant + Multi-City OP Booking Backend",
    version="2.0.0",
)

# CORS: Allow Dart / HTML frontend to call this API
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/api/health")
def health_check() -> dict:
    """Health check for deployment / monitoring."""
    return {"status": "OK", "service": "clinix-ai-backend", "version": "2.0.0"}

@app.post("/api/triage", response_model=TriageResponse)
def triage_endpoint(payload: TriageRequest) -> TriageResponse:
    """
    Main chat endpoint.
    Frontend sends: {"message": "I have fever"}
    Backend returns: condition + tests + advice
    """
    try:
        logger.info("Triage request: %s", payload.message[:100])
        return triage_message(payload.message)
    except Exception:
        logger.exception("Triage failed")
        raise HTTPException(status_code=500, detail="Triage service failed") from None

@app.post("/api/book-op", response_model=BookingResponse)
def book_op_endpoint(payload: BookingRequest) -> BookingResponse:
    """Generate OP token. Format: CLX-DDMMHHMM"""
    token = f"CLX-{datetime.now().strftime('%d%m%H%M')}"
    logger.info("OP booked: %s for %s", token, payload.hospital)
    return BookingResponse(
        token=token,
        hospital=payload.hospital,
        patient_name=payload.patient_name,
    )

@app.get("/api/hospitals")
def hospitals_endpoint(city: str = "guntur") -> dict:
    """
    Return hospitals for given city.
    Example: /api/hospitals?city=bengaluru
    Example: /api/hospitals?city=hyderabad
    Default: guntur (pilot city)
    """
    return {"city": city, "hospitals": get_hospitals(city)}

@app.get("/api/cities")
def cities_endpoint() -> dict:
    """Return supported cities. Example: ["guntur", "bengaluru", "hyderabad"]"""
    return {"cities": get_supported_cities()}

"""
Data models for Clinix-AI.
Defines strict contracts for API requests and responses.
"""

from enum import Enum
from pydantic import BaseModel, Field

class TriageLevel(str, Enum):
    """Severity classification for a user query."""
    EMERGENCY = "EMERGENCY"
    INFO = "INFO"
    UNKNOWN = "UNKNOWN"

class TriageRequest(BaseModel):
    """Incoming chat message from frontend (Dart / HTML)."""
    message: str = Field(..., min_length=1, max_length=500)
    user_id: str | None = None

class TriageResponse(BaseModel):
    """Response sent back to frontend."""
    level: TriageLevel
    condition: str | None = None
    tests: list[str] = []
    advice: str = ""
    is_emergency: bool = False
    disclaimer: str = "Health information only, not a diagnosis. Consult a doctor."

class BookingRequest(BaseModel):
    """OP booking request."""
    hospital: str = Field(..., min_length=1)
    patient_name: str = Field(..., min_length=1)
    phone: str | None = None

class BookingResponse(BaseModel):
    """OP booking confirmation."""
    token: str
    hospital: str
    patient_name: str
    status: str = "CONFIRMED"

"""
Triage Service - Core business logic for Clinix-AI.

Responsibility:
- Detect emergencies BEFORE anything else (safety-first).
- Match user text to a known condition.
- Return structured guidance: tests + advice.

This service has no Flask/FastAPI dependency.
It can be unit-tested independently.
"""

import re
from .models import TriageLevel, TriageResponse

# Emergency patterns are checked first. Never skip this step.
EMERGENCY_PATTERNS = [
    r"\bchest pain\b",
    r"\bheart attack\b",
    r"\bbreathless\b",
    r"\bunconscious\b",
    r"\bheavy bleeding\b",
    r"\bsevere bleeding\b",
]

# Knowledge base: condition -> tests + advice
# In production, this would come from a database, not hardcoded.
CONDITION_DB: dict[str, dict] = {
    "fever": {
        "keywords": ["fever", "temperature", "cold", "cough"],
        "tests": ["CBC", "Dengue NS1", "Widal"],
        "advice": "Rest and stay hydrated. If fever persists >3 days, consult a doctor.",
    },
    "liver cancer": {
        "keywords": ["liver cancer", "jaundice", "yellow eyes", "abdominal pain"],
        "tests": ["LFT", "AFP", "CT Scan Abdomen", "Ultrasound"],
        "advice": "Consult a Gastroenterologist / Oncologist immediately. Do not delay if jaundice present.",
    },
    "heart attack": {
        "keywords": ["heart attack", "chest pain"],
        "tests": ["ECG", "Troponin", "Echo"],
        "advice": "Call 108 immediately. Do not wait for chat response.",
    },
    "bp": {
        "keywords": ["bp", "blood pressure", "headache", "dizziness"],
        "tests": ["BP Monitoring", "ECG", "Lipid Profile"],
        "advice": "Get BP checked. Reduce salt intake and monitor regularly.",
    },
    "diabetes": {
        "keywords": ["diabetes", "sugar", "frequent urination", "excessive thirst"],
        "tests": ["FBS", "PPBS", "HbA1c"],
        "advice": "Get sugar test done. Follow diet and consult physician.",
    },
    "asthma": {
        "keywords": ["asthma", "wheezing", "shortness of breath"],
        "tests": ["Spirometry", "Peak Flow", "Chest X-Ray"],
        "advice": "Keep inhaler handy. If breathlessness increases, seek emergency care.",
    },
}

def _is_emergency(text: str) -> bool:
    """Return True if text matches any emergency pattern."""
    for pattern in EMERGENCY_PATTERNS:
        if re.search(pattern, text, re.IGNORECASE):
            return True
    return False

def _find_condition(text: str) -> str | None:
    """Find first matching condition by keyword search."""
    lowered = text.lower()
    for condition, data in CONDITION_DB.items():
        for keyword in data["keywords"]:
            if keyword in lowered:
                return condition
    return None

def triage_message(message: str) -> TriageResponse:
    """
    Main entry point for triage.
    Order matters:
    1. Emergency check
    2. Condition match
    3. Fallback
    """
    # Step 1: Safety first
    if _is_emergency(message):
        return TriageResponse(
            level=TriageLevel.EMERGENCY,
            advice="Critical symptom detected. Call 108 immediately.",
            is_emergency=True,
        )

    # Step 2: Normal condition
    condition = _find_condition(message)
    if condition:
        data = CONDITION_DB[condition]
        return TriageResponse(
            level=TriageLevel.INFO,
            condition=condition,
            tests=data["tests"],
            advice=data["advice"],
            is_emergency=(condition == "heart attack"),
        )

    # Step 3: No match
    return TriageResponse(
        level=TriageLevel.UNKNOWN,
        advice="I could not understand. Try: Fever, BP, Diabetes, Liver Cancer, Asthma.",
)

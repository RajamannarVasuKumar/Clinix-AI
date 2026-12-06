# Clinix-AI - Python Backend

**Frontend:** Dart (Flutter) + HTML
**Backend:** Python + FastAPI

## What is this?
AI Health Assistant + Multi-City OP Booking Backend.
Piloted in Guntur, designed to scale to any city in India.

## Architecture
- backend-python/
- app.py - API layer only, no business logic
- requirements.txt
- README.md
- src/
- __init__.py
- models.py - Pydantic contracts
- triage_service.py - Core logic
- hospitals.py - Multi-city data layer

## Why This Design?
- **Separation of Concerns:** API, Logic, Data are separate.
- **Safety First:** Emergency detection runs before condition matching.
- **Scalable:** Adding a new city needs only data in hospitals.py, no code change.
- **Testable:** triage_service.py has no FastAPI dependency, can be unit-tested.

## Run
- Step 1: pip install -r requirements.txt
- Step 2: uvicorn app:app --reload --port 8000

## APIs
- GET /api/health
- POST /api/triage - Body: {"message": "I have fever"}
- POST /api/book-op - Body: {"hospital": "Apollo Hospitals", "patient_name": "Vasu"}
- GET /api/hospitals?city=bengaluru
- GET /api/hospitals?city=hyderabad
- GET /api/hospitals?city=guntur
- GET /api/cities
- Docs: /docs

## Supported Cities
- Guntur (Pilot)
- Bengaluru
- Hyderabad

## How It Works
1. User types symptom - Example: cancer, fever, chest pain
2. Backend checks emergency first - If emergency, says Call 108
3. Backend matches condition - Returns tests + advice
4. User selects city - Backend returns hospitals for that city
5. User books OP - Backend generates token CLX-DDMMHHMM

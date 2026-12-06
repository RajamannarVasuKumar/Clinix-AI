"""
Hospital Directory - Multi-City, Scalable Design.

Design Decision:
- Started as Guntur pilot (real user problem).
- Now supports any city via CITY_HOSPITALS dict.
- Adding a new city = adding data only, no logic change.
- This is how production systems scale.
"""

from dataclasses import dataclass

@dataclass(frozen=True)
class Hospital:
    name: str
    city: str
    area: str
    phone: str
    op_timing: str

# Pilot: Guntur | Scale: Bengaluru, Hyderabad
# New city add cheyali ante, ikkada 3 lines add cheste chalu.
CITY_HOSPITALS: dict[str, list[Hospital]] = {
    "guntur": [
        Hospital("GGH Guntur", "Guntur", "Guntur", "0863-2234666", "9 AM - 1 PM"),
        Hospital("NRI General Hospital", "Guntur", "Chinakakani", "0863-2222555", "9 AM - 4 PM"),
        Hospital("Lalitha Super Speciality", "Guntur", "Guntur", "0863-2222666", "9 AM - 5 PM"),
    ],
    "bengaluru": [
        Hospital("Apollo Hospitals", "Bengaluru", "Bannerghatta Road", "080-2630-4050", "9 AM - 5 PM"),
        Hospital("Manipal Hospitals", "Bengaluru", "Old Airport Road", "080-2502-4444", "9 AM - 5 PM"),
        Hospital("Victoria Hospital", "Bengaluru", "KR Market", "080-2670-1150", "9 AM - 1 PM"),
    ],
    "hyderabad": [
        Hospital("Gandhi Hospital", "Hyderabad", "Secunderabad", "040-2750-2525", "9 AM - 1 PM"),
        Hospital("Apollo Hospitals", "Hyderabad", "Jubilee Hills", "040-2360-7777", "9 AM - 5 PM"),
        Hospital("Yashoda Hospitals", "Hyderabad", "Somajiguda", "040-4567-4567", "9 AM - 5 PM"),
    ],
}

def get_hospitals(city: str = "guntur") -> list[dict]:
    """
    Return hospitals for a city.
    Example: get_hospitals("bengaluru")
    If city not found, return Guntur pilot data as fallback.
    """
    city_key = city.lower().strip()
    hospitals = CITY_HOSPITALS.get(city_key, CITY_HOSPITALS["guntur"])

    return [
        {
            "name": h.name,
            "city": h.city,
            "area": h.area,
            "phone": h.phone,
            "op_timing": h.op_timing,
        }
        for h in hospitals
    ]

def get_supported_cities() -> list[str]:
    """Return list of cities we support."""
    return list(CITY_HOSPITALS.keys())

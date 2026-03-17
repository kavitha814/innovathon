from fastapi import APIRouter, HTTPException
from typing import List, Optional
from app.models import ServiceProvider

router = APIRouter()

# Temporary dummy data
DUMMY_PROVIDERS = [
    ServiceProvider(id="1", name="John Doe", category="Electrician", rating=4.8, reviews=120, price_per_hour=450, experience="10+ Years", experience_years=10, location="Koramangala", is_verified=True),
    ServiceProvider(id="2", name="Jane Smith", category="Plumber", rating=4.5, reviews=85, price_per_hour=350, experience="5 Years", experience_years=5, location="Indiranagar", is_verified=False),
    ServiceProvider(id="3", name="Robert Wilson", category="AC Repair", rating=4.9, reviews=210, price_per_hour=600, experience="12 Years", experience_years=12, location="Whitefield", is_verified=True),
]

@router.get("/", response_model=List[ServiceProvider])
async def get_providers(category: Optional[str] = None):
    if category:
        return [p for p in DUMMY_PROVIDERS if p.category.lower() == category.lower()]
    return DUMMY_PROVIDERS

@router.get("/{provider_id}", response_model=ServiceProvider)
async def get_provider(provider_id: str):
    provider = next((p for p in DUMMY_PROVIDERS if p.id == provider_id), None)
    if not provider:
        raise HTTPException(status_code=404, detail="Provider not found")
    return provider

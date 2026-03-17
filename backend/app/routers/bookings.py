from fastapi import APIRouter, HTTPException
from app.models import Booking, BookingCreate
from typing import List

router = APIRouter()

# Temporary dummy data
DUMMY_BOOKINGS = []

@router.post("/", response_model=Booking)
async def create_booking(booking: BookingCreate):
    new_booking = Booking(id=str(len(DUMMY_BOOKINGS) + 1), **booking.model_dump())
    DUMMY_BOOKINGS.append(new_booking)
    return new_booking

@router.get("/seeker/{seeker_id}", response_model=List[Booking])
async def get_seeker_bookings(seeker_id: str):
    return [b for b in DUMMY_BOOKINGS if b.seeker_id == seeker_id]

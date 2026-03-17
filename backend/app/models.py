from pydantic import BaseModel, Field
from typing import List, Optional

class UserBase(BaseModel):
    phone_number: str
    name: Optional[str] = None
    email: Optional[str] = None
    role: str = "seeker" # seeker, provider, admin

class UserCreate(UserBase):
    pass

class User(UserBase):
    id: str

class ServiceProviderBase(BaseModel):
    name: str
    category: str
    rating: float = 0.0
    reviews: int = 0
    price_per_hour: float
    experience: str
    experience_years: int
    location: str
    image_url: Optional[str] = None
    is_verified: bool = False

class ServiceProviderCreate(ServiceProviderBase):
    user_id: str

class ServiceProvider(ServiceProviderBase):
    id: str

class BookingBase(BaseModel):
    seeker_id: str
    provider_id: str
    service_type: str
    booking_time: str
    status: str = "pending" # pending, accepted, completed, cancelled
    total_amount: float

class BookingCreate(BookingBase):
    pass

class Booking(BookingBase):
    id: str

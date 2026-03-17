from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.routers import providers, bookings

app = FastAPI(title="ServiceHub API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(providers.router, prefix="/api/providers", tags=["providers"])
app.include_router(bookings.router, prefix="/api/bookings", tags=["bookings"])

@app.get("/")
async def root():
    return {"message": "Welcome to ServiceHub API"}

@app.get("/health")
async def health_check():
    return {"status": "healthy"}

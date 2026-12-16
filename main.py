from fastapi import FastAPI
from fastapi.concurrency import asynccontextmanager
from fastapi.responses import RedirectResponse
from dashboard.dashboard import setup_admin_panel
from database.database import Base, engine
import os
from models.models import User
from sqlalchemy.orm import Session
from routers import (
    auth,
    actions,
    commodity,
    simulation,
    transfer,
    user,
    admin,
    industry,
    socialClass,
    stocks,
    trace,
    templates,
)


# Always create the admin user on startup if it doesn't exist
@asynccontextmanager
async def lifespan(app: FastAPI):
    # Runs once on startup before the server accepts requests
    with Session(engine) as session:
        admin = session.query(User).filter(User.username == "admin").first()
        if not admin:
            admin = User(
                username="admin",
                password=os.getenv("ADMIN_PASSWORD_HASH"),  # match your User field name
                api_key=os.getenv("ADMIN_API_KEY"),
            )
            session.add(admin)
            session.commit()

    yield  # FastAPI runs and serves requests here

    # Any shutdown cleanup goes below yield (none needed here)


app = FastAPI(lifespan=lifespan)

# 💡 Create the central administrative dash gateway
#  old code, delete after testing
# admin = Admin(app, engine)
# users = []

Base.metadata.create_all(bind=engine)

setup_admin_panel(app)


@app.get("/")
def reroute():
    return RedirectResponse(url="/docs", status_code=303)


app.include_router(auth.router)
app.include_router(actions.router)
app.include_router(admin.router)
app.include_router(socialClass.router)
app.include_router(user.router)
app.include_router(commodity.router)
app.include_router(industry.router)
app.include_router(simulation.router)
app.include_router(stocks.router)
app.include_router(templates.router)
app.include_router(trace.router)
app.include_router(transfer.router)

# app.include_router(tests.router)

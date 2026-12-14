from fastapi import FastAPI
from fastapi.responses import RedirectResponse
from dashboard.dashboard import setup_admin_panel
from database.database import Base, engine

from routers import (
    auth,
    actions,
    commodity,
    simulation,
    user,
    admin,
    industry,
    socialClass,
    stocks,
    trace,
    templates,
)

app = FastAPI()

# 💡 Create the central administrative dash gateway
# admin = Admin(app, engine)


users = []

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

# app.include_router(tests.router)

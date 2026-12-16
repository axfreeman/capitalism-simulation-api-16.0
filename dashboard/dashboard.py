"""
This module sets up the admin dashboard for the FastAPI application using SQLAdmin."""

from sqladmin import Admin, ModelView
from database.database import engine
from models.models import User, Simulation, Commodity, Industry


class RegisteredUserAdmin(ModelView, model=User):
    column_list = [User.username]
    column_searchable_list = [User.username, User.api_key]
    can_delete = True  # Activates the row purge mechanism


class UserAdmin(ModelView, model=User):
    name_plural = "Users"
    column_searchable_list = [User.username, User.api_key]
    can_delete = True


class SimulationAdmin(ModelView, model=Simulation):
    __tablename__ = "simulations"
    name_plural = "Simulations"
    column_list = [
        Simulation.id,
        Simulation.name,
        Simulation.username,
        Simulation.state,
    ]
    column_searchable_list = [Simulation.name, Simulation.username]
    can_delete = True


class CommodityAdmin(ModelView, model=Commodity):
    name_plural = "Commodities"
    column_searchable_list = [Commodity.name, Simulation.name]
    can_delete = True


class IndustryAdmin(ModelView, model=Industry):
    name_plural = "Industries"
    column_searchable_list = [Industry.name, Simulation.name]
    can_delete = True


# THE ENTRY POINT: initialization hook for main.py to call
def setup_admin_panel(app):
    # Bind the dashboard frame to the FastAPI instance to make it accessible at /dashboard
    sql_admin = Admin(app, engine, base_url="/dashboard")

    # Register your views into the menu grid
    sql_admin.add_view(UserAdmin)
    sql_admin.add_view(SimulationAdmin)
    sql_admin.add_view(CommodityAdmin)
    sql_admin.add_view(IndustryAdmin)

    return sql_admin

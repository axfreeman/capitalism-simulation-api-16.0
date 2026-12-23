import json
import os
from fastapi import APIRouter, Depends, File, HTTPException, UploadFile, status
from fastapi.responses import JSONResponse
from sqlalchemy.orm import Session

from authorization.api_key_auth import get_api_key
from database.database import get_session
from models.models import (
    Class_stock,
    Commodity,
    Industry,
    Industry_stock,
    Simulation,
    SocialClass,
    User,
)

TEMPLATE_BUNDLE_SCHEMA_VERSION = "1.0"

router = APIRouter(prefix="/transfer", tags=["Transfer"])


def serialize_clean(obj, exclude_fields: set[str]) -> dict:
    """Converts a SQLAlchemy model row into a plain dictionary, skipping excluded columns."""
    return {
        col.name: getattr(obj, col.name)
        for col in obj.__table__.columns
        if col.name not in exclude_fields
    }


def serialize_simulation_tree(sim: Simulation, session: Session) -> dict:
    """Serializes a Simulation and its commodities, industries, classes, and stocks."""
    commodities = (
        session.query(Commodity)
        .filter(Commodity.simulation_id == sim.id)
        .order_by(Commodity.display_order)
        .all()
    )
    commodity_name_by_id = {c.id: c.name for c in commodities}

    exported_commodities = [
        serialize_clean(c, {"id", "simulation_id", "successor_id"}) for c in commodities
    ]

    industries = session.query(Industry).filter(Industry.simulation_id == sim.id).all()
    exported_industries = []
    for ind in industries:
        ind_data = serialize_clean(ind, {"id", "simulation_id", "successor_id"})
        stocks = (
            session.query(Industry_stock)
            .filter(Industry_stock.industry_id == ind.id)
            .all()
        )
        ind_data["stocks"] = [
            {
                "commodity_name": commodity_name_by_id[s.commodity_id],
                **serialize_clean(
                    s, {"id", "simulation_id", "industry_id", "commodity_id"}
                ),
            }
            for s in stocks
        ]
        exported_industries.append(ind_data)

    social_classes = (
        session.query(SocialClass).filter(SocialClass.simulation_id == sim.id).all()
    )
    exported_classes = []
    for sc in social_classes:
        sc_data = serialize_clean(sc, {"id", "simulation_id", "successor_id"})
        stocks = session.query(Class_stock).filter(Class_stock.class_id == sc.id).all()
        sc_data["stocks"] = [
            {
                "commodity_name": commodity_name_by_id[s.commodity_id],
                **serialize_clean(
                    s, {"id", "simulation_id", "class_id", "commodity_id"}
                ),
            }
            for s in stocks
        ]
        exported_classes.append(sc_data)

    return {
        **serialize_clean(sim, {"id", "time_stamp", "username", "state"}),
        "commodities": exported_commodities,
        "industries": exported_industries,
        "social_classes": exported_classes,
    }


import os


def ensure_admin_user(session: Session, admin_username: str = "admin") -> User:
    """Returns existing admin User, or creates one from .env on a blank DB."""
    admin = session.query(User).filter(User.username == admin_username).first()
    if admin:
        return admin

    password_hash = os.getenv("ADMIN_PASSWORD_HASH")
    api_key = os.getenv("ADMIN_API_KEY")

    if not password_hash or not api_key:
        raise ValueError(
            f"Admin user '{admin_username}' does not exist. "
            "Set ADMIN_PASSWORD_HASH and ADMIN_API_KEY in your environment (.env) "
            "before running seed."
        )

    admin = User(
        username=admin_username,
        # Map these to your actual models.User column names:
        password_hash=password_hash,
        api_key=api_key,
    )
    session.add(admin)
    session.flush()
    return admin


def insert_imported_simulation(
    payload: dict,
    session: Session,
    owner_username: str,
    as_template: bool = False,
    commit: bool = True,
) -> Simulation:
    """Core helper that inserts a portable simulation JSON tree into PostgreSQL."""
    data = dict(payload)

    commodities_data = list(data.pop("commodities", []))
    industries_data = list(data.pop("industries", []))
    classes_data = list(data.pop("social_classes", []))

    for bad_key in ("id", "time_stamp", "username", "state"):
        data.pop(bad_key, None)

    sim = Simulation(
        **data,
        username="admin" if as_template else owner_username,
        state="TEMPLATE" if as_template else "RUNNING",
        time_stamp=0,
    )

    session.add(sim)
    session.flush()

    commodity_id_by_name: dict[str, int] = {}
    for c_raw in commodities_data:
        c_item = dict(c_raw)
        for bad_key in ("id", "simulation_id", "successor_id"):
            c_item.pop(bad_key, None)

        c_obj = Commodity(**c_item, simulation_id=sim.id)
        session.add(c_obj)
        session.flush()
        commodity_id_by_name[c_obj.name] = c_obj.id

    for ind_raw in industries_data:
        ind_item = dict(ind_raw)
        stocks_data = list(ind_item.pop("stocks", []))
        for bad_key in ("id", "simulation_id", "successor_id"):
            ind_item.pop(bad_key, None)

        ind_obj = Industry(**ind_item, simulation_id=sim.id)
        session.add(ind_obj)
        session.flush()

        for s_raw in stocks_data:
            s_item = dict(s_raw)
            comm_name = s_item.pop("commodity_name")
            if comm_name not in commodity_id_by_name:
                raise ValueError(
                    f"Unknown commodity_name '{comm_name}' in industry '{ind_obj.name}'."
                )
            for bad_key in ("id", "simulation_id", "industry_id", "commodity_id"):
                s_item.pop(bad_key, None)

            stock_obj = Industry_stock(
                **s_item,
                simulation_id=sim.id,
                industry_id=ind_obj.id,
                commodity_id=commodity_id_by_name[comm_name],
            )
            session.add(stock_obj)

    for sc_raw in classes_data:
        sc_item = dict(sc_raw)
        stocks_data = list(sc_item.pop("stocks", []))
        for bad_key in ("id", "simulation_id", "successor_id"):
            sc_item.pop(bad_key, None)

        sc_obj = SocialClass(**sc_item, simulation_id=sim.id)
        session.add(sc_obj)
        session.flush()

        for s_raw in stocks_data:
            s_item = dict(s_raw)
            comm_name = s_item.pop("commodity_name")
            if comm_name not in commodity_id_by_name:
                raise ValueError(
                    f"Unknown commodity_name '{comm_name}' in social class '{sc_obj.name}'."
                )
            for bad_key in ("id", "simulation_id", "class_id", "commodity_id"):
                s_item.pop(bad_key, None)

            stock_obj = Class_stock(
                **s_item,
                simulation_id=sim.id,
                class_id=sc_obj.id,
                commodity_id=commodity_id_by_name[comm_name],
            )
            session.add(stock_obj)

    if commit:
        session.commit()
        session.refresh(sim)
    return sim


def seed_templates_from_bundle(
    bundle: dict,
    session: Session,
    overwrite: bool = False,
) -> dict:
    """Idempotently imports TEMPLATE simulations from a templates_seed.json bundle."""
    templates = bundle.get("templates")
    if not isinstance(templates, list):
        raise ValueError("Invalid bundle: expected 'templates' list.")

    ensure_admin_user(session, admin_username="admin")

    existing_templates = {
        sim.name: sim
        for sim in session.query(Simulation)
        .filter(Simulation.state == "TEMPLATE")
        .all()
    }

    created: list[str] = []
    skipped: list[str] = []
    replaced: list[str] = []

    try:
        for tpl in templates:
            name = tpl.get("name")
            if not name:
                raise ValueError("Template entry missing 'name'.")

            existing = existing_templates.get(name)
            if existing is not None:
                if not overwrite:
                    skipped.append(name)
                    continue
                session.delete(existing)
                session.flush()
                replaced.append(name)
            else:
                created.append(name)

            insert_imported_simulation(
                payload=tpl,
                session=session,
                owner_username="admin",
                as_template=True,
                commit=False,
            )

        session.commit()
    except Exception:
        session.rollback()
        raise

    return {
        "schema_version": bundle.get("schema_version", TEMPLATE_BUNDLE_SCHEMA_VERSION),
        "created": created,
        "replaced": replaced,
        "skipped": skipped,
    }


@router.get("/templates/export")
def export_template_bundle(
    session: Session = Depends(get_session),
    current_user: User = Depends(get_api_key),
):
    templates = (
        session.query(Simulation)
        .filter(Simulation.state == "TEMPLATE")
        .order_by(Simulation.id)
        .all()
    )
    bundle = {
        "schema_version": TEMPLATE_BUNDLE_SCHEMA_VERSION,
        "templates": [serialize_simulation_tree(sim, session) for sim in templates],
    }
    return JSONResponse(
        content=bundle,
        headers={"Content-Disposition": 'attachment; filename="templates_seed.json"'},
    )


@router.post("/templates/seed")
def seed_templates_endpoint(
    bundle: dict,
    overwrite: bool = False,
    session: Session = Depends(get_session),
    current_user: User = Depends(get_api_key),
):
    try:
        summary = seed_templates_from_bundle(bundle, session, overwrite=overwrite)
    except ValueError as exc:
        raise HTTPException(status_code=status.HTTP_400_BAD_REQUEST, detail=str(exc))
    return summary


@router.post("/import", status_code=status.HTTP_201_CREATED)
async def import_simulation(
    file: UploadFile = File(...),
    session: Session = Depends(get_session),
    current_user: User = Depends(get_api_key),
):
    raw_bytes = await file.read()
    try:
        payload = json.loads(raw_bytes.decode("utf-8"))
    except (UnicodeDecodeError, json.JSONDecodeError) as exc:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail=f"Invalid JSON upload: {exc}",
        )

    if not isinstance(payload, dict):
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Simulation import payload must be a JSON object.",
        )

    try:
        sim = insert_imported_simulation(
            payload=payload,
            session=session,
            owner_username=current_user.username,
            as_template=False,
            commit=True,
        )
    except (ValueError, KeyError, TypeError) as exc:
        session.rollback()
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail=f"Invalid simulation payload: {exc}",
        )

    return {
        "id": sim.id,
        "name": sim.name,
        "username": sim.username,
        "state": sim.state,
        "time_stamp": sim.time_stamp,
    }


@router.get("/{simulation_id}/export")
def export_simulation(
    simulation_id: int,
    session: Session = Depends(get_session),
    current_user: User = Depends(get_api_key),
):
    sim = session.query(Simulation).filter(Simulation.id == simulation_id).first()
    if not sim:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Simulation {simulation_id} not found.",
        )

    payload = serialize_simulation_tree(sim, session)
    safe_name = "".join(
        ch if ch.isalnum() or ch in ("-", "_") else "_" for ch in sim.name.lower()
    )
    return JSONResponse(
        content=payload,
        headers={
            "Content-Disposition": f'attachment; filename="{safe_name}_export.json"'
        },
    )

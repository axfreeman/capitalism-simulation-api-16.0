from fastapi import APIRouter, Depends, HTTPException, status
from fastapi.responses import JSONResponse
from sqlalchemy.orm import Session
from database.database import get_session
from authorization.api_key_auth import get_api_key
from fastapi import File, UploadFile
import json
from models.models import (
    User,
    Simulation,
    Commodity,
    Industry,
    SocialClass,
    Industry_stock,
    Class_stock,
)

router = APIRouter(prefix="/transfer", tags=["Transfer"])


def serialize_clean(obj, exclude_fields: set[str]) -> dict:
    """Converts a SQLAlchemy model row into a plain dictionary, skipping excluded columns."""
    return {
        col.name: getattr(obj, col.name)
        for col in obj.__table__.columns
        if col.name not in exclude_fields
    }


@router.get("/{simulation_id}/export", tags=["Transfer"])
def export_simulation(
    simulation_id: int,
    session: Session = Depends(get_session),
    current_user: User = Depends(get_api_key),
):
    """
    Exports a complete **Simulation** along with all of its nested children and grandchildren:

    * **Commodities** (sorted by `display_order`)
    * **Industries** and their nested **Industry Stocks**
    * **Social Classes** and their nested **Class Stocks**

    All internal database primary keys (`id`) and foreign keys are stripped and replaced with
    portable `commodity_name` references so the resulting `.json` file can be re-imported cleanly.
    """

    # 1. Fetch the parent Simulation
    sim = session.query(Simulation).filter(Simulation.id == simulation_id).first()
    if not sim:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Simulation {simulation_id} not found.",
        )

    # 2. Fetch Commodities and build a lookup map (id -> name)
    commodities = (
        session.query(Commodity)
        .filter(Commodity.simulation_id == simulation_id)
        .order_by(Commodity.display_order)
        .all()
    )
    commodity_name_by_id = {c.id: c.name for c in commodities}

    exported_commodities = [
        serialize_clean(c, {"id", "simulation_id", "successor_id"}) for c in commodities
    ]

    # 3. Fetch Industries and nest their Industry_stock children
    industries = (
        session.query(Industry).filter(Industry.simulation_id == simulation_id).all()
    )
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

    # 4. Fetch SocialClasses and nest their Class_stock children
    social_classes = (
        session.query(SocialClass)
        .filter(SocialClass.simulation_id == simulation_id)
        .all()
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

    # 5. Assemble the full portable JSON document
    payload = {
        **serialize_clean(sim, {"id", "time_stamp", "username"}),
        "commodities": exported_commodities,
        "industries": exported_industries,
        "social_classes": exported_classes,
    }

    safe_name = "".join(
        ch if ch.isalnum() or ch in ("-", "_") else "_" for ch in sim.name.lower()
    )
    return JSONResponse(
        content=payload,
        headers={
            "Content-Disposition": f'attachment; filename="{safe_name}_export.json"'
        },
    )


def insert_imported_simulation(
    payload: dict,
    session: Session,
    owner_username: str,
    as_template: bool = False,
) -> Simulation:
    """Core helper that inserts a portable simulation JSON tree into PostgreSQL."""
    # Work on a shallow copy so caller's dict isn't mutated unexpectedly
    data = dict(payload)

    commodities_data = data.pop("commodities", [])
    industries_data = data.pop("industries", [])
    classes_data = data.pop("social_classes", [])

    # Strip any accidental IDs if someone edited the JSON manually
    for bad_key in ("id", "time_stamp", "username"):
        data.pop(bad_key, None)

    # 1. Insert parent Simulation
    sim = Simulation(
        **data,
        username="admin" if as_template else owner_username,
        time_stamp=0,
    )
    if as_template:
        sim.state = "TEMPLATE"

    session.add(sim)
    session.flush()  # Generates sim.id

    # 2. Insert Commodities and map name -> new database id
    commodity_id_by_name = {}
    for c_raw in commodities_data:
        c_item = dict(c_raw)
        for bad_key in ("id", "simulation_id", "successor_id"):
            c_item.pop(bad_key, None)

        c_obj = Commodity(**c_item, simulation_id=sim.id)
        session.add(c_obj)
        session.flush()
        commodity_id_by_name[c_obj.name] = c_obj.id

    # 3. Insert Industries and their nested Industry_stock rows
    for ind_raw in industries_data:
        ind_item = dict(ind_raw)
        stocks_data = ind_item.pop("stocks", [])
        for bad_key in ("id", "simulation_id", "successor_id"):
            ind_item.pop(bad_key, None)

        ind_obj = Industry(**ind_item, simulation_id=sim.id)
        session.add(ind_obj)
        session.flush()

        for s_raw in stocks_data:
            s_item = dict(s_raw)
            comm_name = s_item.pop("commodity_name")
            for bad_key in ("id", "simulation_id", "industry_id", "commodity_id"):
                s_item.pop(bad_key, None)

            stock_obj = Industry_stock(
                **s_item,
                simulation_id=sim.id,
                industry_id=ind_obj.id,
                commodity_id=commodity_id_by_name[comm_name],
            )
            session.add(stock_obj)

    # 4. Insert SocialClasses and their nested Class_stock rows
    for sc_raw in classes_data:
        sc_item = dict(sc_raw)
        stocks_data = sc_item.pop("stocks", [])
        for bad_key in ("id", "simulation_id", "successor_id"):
            sc_item.pop(bad_key, None)

        sc_obj = SocialClass(**sc_item, simulation_id=sim.id)
        session.add(sc_obj)
        session.flush()

        for s_raw in stocks_data:
            s_item = dict(s_raw)
            comm_name = s_item.pop("commodity_name")
            for bad_key in ("id", "simulation_id", "class_id", "commodity_id"):
                s_item.pop(bad_key, None)

            stock_obj = Class_stock(
                **s_item,
                simulation_id=sim.id,
                class_id=sc_obj.id,
                commodity_id=commodity_id_by_name[comm_name],
            )
            session.add(stock_obj)

    session.commit()
    session.refresh(sim)
    return sim


@router.post("/import", status_code=status.HTTP_201_CREATED, tags=["Transfer"])
async def import_simulation_file(
    file: UploadFile = File(...),
    as_template: bool = False,
    session: Session = Depends(get_session),
    current_user: User = Depends(get_api_key),
):
    """
    Creates a brand-new Simulation (with freshly auto-incremented database IDs) from an uploaded JSON file.

    * **Ownership:** Assigned to the currently authenticated user (or `admin` when `as_template=true`).
    * **Templates:** Setting `as_template=true` requires **admin** privileges and forces `state="TEMPLATE"`.
    * **Atomicity:** Any invalid or missing `commodity_name` reference rolls back the entire transaction.
    """
    if as_template and current_user.username != "admin":
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="Only admin can import simulations as templates.",
        )

    try:
        raw_bytes = await file.read()
        payload = json.loads(raw_bytes.decode("utf-8"))
        sim = insert_imported_simulation(
            payload=payload,
            session=session,
            owner_username=current_user.username,
            as_template=as_template,
        )
        return {
            "message": f"Successfully imported '{sim.name}'",
            "simulation_id": sim.id,
            "state": sim.state,
        }
    except json.JSONDecodeError:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Uploaded file is not valid JSON.",
        )
    except KeyError as e:
        session.rollback()
        raise HTTPException(
            status_code=status.HTTP_422_UNPROCESSABLE_ENTITY,
            detail=f"Missing or unknown commodity reference in JSON: {e}",
        )
    except Exception as e:
        session.rollback()
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail=f"Import failed: {str(e)}",
        )

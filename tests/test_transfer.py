import io
import json
import unittest
from types import SimpleNamespace

from fastapi import FastAPI
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker
from sqlalchemy.pool import StaticPool

from authorization.api_key_auth import get_api_key
from database.database import Base, get_session
from models.models import (
    Class_stock,
    Commodity,
    Industry,
    Industry_stock,
    Simulation,
    SocialClass,
)
from routers.transfer import router as transfer_router


class TransferEndpointsTest(unittest.TestCase):
    def setUp(self) -> None:
        self.engine = create_engine(
            "sqlite://",
            connect_args={"check_same_thread": False},
            poolclass=StaticPool,
        )
        SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=self.engine)
        Base.metadata.create_all(bind=self.engine)
        self.db_session = SessionLocal()

        app = FastAPI()
        app.include_router(transfer_router)

        fake_user = SimpleNamespace(username="alice")

        def override_get_session():
            try:
                yield self.db_session
            finally:
                pass

        def override_get_api_key():
            return fake_user

        app.dependency_overrides[get_session] = override_get_session
        app.dependency_overrides[get_api_key] = override_get_api_key

        self._client_cm = TestClient(app)
        self.client = self._client_cm.__enter__()

    def tearDown(self) -> None:
        self._client_cm.__exit__(None, None, None)
        self.db_session.close()
        Base.metadata.drop_all(bind=self.engine)
        self.engine.dispose()

    def _seed_sample_simulation(
        self,
        name: str = "Classical Model",
        state: str = "TEMPLATE",
        username: str = "admin",
        time_stamp: int = 0,
    ) -> Simulation:
        sim = Simulation(
            name=name,
            state=state,
            username=username,
            time_stamp=time_stamp,
            successor_id=999,
        )
        self.db_session.add(sim)
        self.db_session.flush()

        corn = Commodity(
            simulation_id=sim.id,
            name="Corn",
            display_order=1,
            successor_id=101,
        )
        iron = Commodity(
            simulation_id=sim.id,
            name="Iron",
            display_order=2,
            successor_id=102,
        )
        self.db_session.add_all([corn, iron])
        self.db_session.flush()

        farming = Industry(
            simulation_id=sim.id,
            name="Farming",
            successor_id=201,
        )
        self.db_session.add(farming)
        self.db_session.flush()

        self.db_session.add(
            Industry_stock(
                simulation_id=sim.id,
                industry_id=farming.id,
                commodity_id=corn.id,
            )
        )

        workers = SocialClass(
            simulation_id=sim.id,
            name="Workers",
            successor_id=301,
        )
        self.db_session.add(workers)
        self.db_session.flush()

        self.db_session.add(
            Class_stock(
                simulation_id=sim.id,
                class_id=workers.id,
                commodity_id=iron.id,
            )
        )

        self.db_session.commit()
        self.db_session.refresh(sim)
        return sim

    def test_export_simulation_strips_transient_fields_and_maps_stocks(self) -> None:
        sim = self._seed_sample_simulation(
            name="Base Template",
            state="TEMPLATE",
            username="admin",
            time_stamp=12,
        )

        response = self.client.get(f"/transfer/{sim.id}/export")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(
            response.headers["content-disposition"],
            'attachment; filename="base_template_export.json"',
        )

        data = response.json()
        self.assertEqual(data["name"], "Base Template")
        for field in ("id", "state", "username", "time_stamp", "successor_id"):
            self.assertNotIn(field, data)

        self.assertEqual([c["name"] for c in data["commodities"]], ["Corn", "Iron"])
        for c in data["commodities"]:
            self.assertNotIn("successor_id", c)

        self.assertEqual(data["industries"][0]["name"], "Farming")
        self.assertNotIn("successor_id", data["industries"][0])
        self.assertEqual(data["industries"][0]["stocks"][0]["commodity_name"], "Corn")

        self.assertEqual(data["social_classes"][0]["name"], "Workers")
        self.assertNotIn("successor_id", data["social_classes"][0])
        self.assertEqual(
            data["social_classes"][0]["stocks"][0]["commodity_name"], "Iron"
        )

    def test_export_simulation_not_found(self) -> None:
        response = self.client.get("/transfer/999999/export")
        self.assertEqual(response.status_code, 404)

    def test_import_simulation_creates_running_sim_for_current_user(self) -> None:
        source = self._seed_sample_simulation(name="Exported Sim")
        exported = self.client.get(f"/transfer/{source.id}/export").json()
        exported["state"] = "TEMPLATE"
        exported["username"] = "someone_else"
        exported["time_stamp"] = 42

        payload_bytes = json.dumps(exported).encode("utf-8")
        files = {"file": ("sim.json", io.BytesIO(payload_bytes), "application/json")}

        response = self.client.post("/transfer/import", files=files)
        self.assertEqual(response.status_code, 201)
        body = response.json()
        self.assertEqual(body["name"], "Exported Sim")
        self.assertEqual(body["username"], "alice")
        self.assertEqual(body["state"], "RUNNING")
        self.assertEqual(body["time_stamp"], 0)

        imported_sim = (
            self.db_session.query(Simulation).filter(Simulation.id == body["id"]).one()
        )
        self.assertIsNone(imported_sim.successor_id)
        commodity_count = (
            self.db_session.query(Commodity)
            .filter(Commodity.simulation_id == imported_sim.id)
            .count()
        )
        self.assertEqual(commodity_count, 2)

    def test_import_simulation_rejects_unknown_stock_commodity(self) -> None:
        source = self._seed_sample_simulation(name="Bad Stock Sim")
        exported = self.client.get(f"/transfer/{source.id}/export").json()
        exported["industries"][0]["stocks"][0]["commodity_name"] = "Unobtainium"

        payload_bytes = json.dumps(exported).encode("utf-8")
        files = {"file": ("bad.json", io.BytesIO(payload_bytes), "application/json")}

        response = self.client.post("/transfer/import", files=files)
        self.assertEqual(response.status_code, 400)
        self.assertIn("Unobtainium", response.json()["detail"])

        sim_count = (
            self.db_session.query(Simulation)
            .filter(Simulation.name == "Bad Stock Sim")
            .count()
        )
        self.assertEqual(sim_count, 1)

    def test_templates_export_only_includes_templates(self) -> None:
        self._seed_sample_simulation(name="Tpl A", state="TEMPLATE")
        self._seed_sample_simulation(name="Live Run", state="RUNNING", username="alice")

        response = self.client.get("/transfer/templates/export")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(
            response.headers["content-disposition"],
            'attachment; filename="templates_seed.json"',
        )

        bundle = response.json()
        self.assertEqual(bundle["schema_version"], "1.0")
        self.assertEqual([t["name"] for t in bundle["templates"]], ["Tpl A"])

    def test_templates_seed_is_idempotent_and_supports_overwrite(self) -> None:
        sim1 = self._seed_sample_simulation(name="Standard", state="TEMPLATE")
        sim2 = self._seed_sample_simulation(name="Crisis", state="TEMPLATE")
        self.assertNotEqual(sim1.id, sim2.id)
        bundle = self.client.get("/transfer/templates/export").json()

        self.db_session.query(Class_stock).delete()
        self.db_session.query(Industry_stock).delete()
        self.db_session.query(SocialClass).delete()
        self.db_session.query(Industry).delete()
        self.db_session.query(Commodity).delete()
        self.db_session.query(Simulation).delete()
        self.db_session.commit()

        first = self.client.post("/transfer/templates/seed", json=bundle)
        self.assertEqual(first.status_code, 200)
        self.assertEqual(first.json()["created"], ["Standard", "Crisis"])
        self.assertEqual(first.json()["skipped"], [])
        self.assertEqual(first.json()["replaced"], [])

        second = self.client.post("/transfer/templates/seed", json=bundle)
        self.assertEqual(second.status_code, 200)
        self.assertEqual(second.json()["created"], [])
        self.assertEqual(second.json()["skipped"], ["Standard", "Crisis"])
        self.assertEqual(second.json()["replaced"], [])

        templates_count = (
            self.db_session.query(Simulation)
            .filter(Simulation.state == "TEMPLATE")
            .count()
        )
        self.assertEqual(templates_count, 2)

        bundle["templates"][0]["description"] = "Updated seed"
        third = self.client.post("/transfer/templates/seed?overwrite=true", json=bundle)
        self.assertEqual(third.status_code, 200)
        self.assertEqual(third.json()["replaced"], ["Standard", "Crisis"])
        self.assertEqual(third.json()["skipped"], [])


if __name__ == "__main__":
    unittest.main()

import argparse
import json
from pathlib import Path
from dotenv import load_dotenv

# Load .env from the API root (one level above scripts/) before importing app modules.
ENV_PATH = Path(__file__).resolve().parent.parent / ".env"
load_dotenv(dotenv_path=ENV_PATH, interpolate=False)

from database.database import SessionLocal
from models.models import Simulation
from routers.transfer import (
    TEMPLATE_BUNDLE_SCHEMA_VERSION,
    seed_templates_from_bundle,
    serialize_simulation_tree,
)

DEFAULT_SEED_PATH = Path("seeds/templates_seed.json")


def export_templates(output_path: Path) -> None:
    session = SessionLocal()
    try:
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
        output_path.parent.mkdir(parents=True, exist_ok=True)
        output_path.write_text(json.dumps(bundle, indent=2), encoding="utf-8")
        print(f"Exported {len(templates)} templates to {output_path}")
    finally:
        session.close()


def seed_templates(input_path: Path, overwrite: bool) -> None:
    bundle = json.loads(input_path.read_text(encoding="utf-8"))
    session = SessionLocal()
    try:
        summary = seed_templates_from_bundle(
            bundle=bundle,
            session=session,
            overwrite=overwrite,
        )
        print(json.dumps(summary, indent=2))
    finally:
        session.close()


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Export or idempotently seed TEMPLATE simulations."
    )
    subparsers = parser.add_subparsers(dest="command", required=True)

    export_parser = subparsers.add_parser(
        "export", help="Export TEMPLATE simulations to a JSON bundle."
    )
    export_parser.add_argument(
        "--file", type=Path, default=DEFAULT_SEED_PATH, help="Output JSON path."
    )

    seed_parser = subparsers.add_parser(
        "seed", help="Seed TEMPLATE simulations from a JSON bundle."
    )
    seed_parser.add_argument(
        "--file", type=Path, default=DEFAULT_SEED_PATH, help="Input JSON path."
    )
    seed_parser.add_argument(
        "--overwrite",
        action="store_true",
        help="Replace existing TEMPLATE simulations with matching names.",
    )

    args = parser.parse_args()
    if args.command == "export":
        export_templates(args.file)
    elif args.command == "seed":
        seed_templates(args.file, overwrite=args.overwrite)


if __name__ == "__main__":
    main()

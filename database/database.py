from report.custom_log import logger
from sqlalchemy import create_engine
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker
from dotenv import load_dotenv
import os

load_dotenv()

DATABASE_URL = os.getenv("DATABASE_URL")
# from authorization.config import SQLALCHEMY_DATABASE_URL

logger.info(f"Connecting to database at {DATABASE_URL}")

engine = create_engine(
    DATABASE_URL,
    pool_size=10,  # Keeps up to 10 connections open for fast reuse
    max_overflow=20,  # Spawns up to 20 extra connections during heavy user load
    pool_recycle=3600,  # Drops stale server links after 1 hour to prevent timeouts
)

# engine=create_engine(SQLALCHEMY_DATABASE_URL)

Base = declarative_base()

SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)


def get_session():
    session = SessionLocal()
    try:
        yield session
    finally:
        session.close()

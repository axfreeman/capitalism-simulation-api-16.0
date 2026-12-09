from sqlalchemy import create_engine
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker
from dotenv import load_dotenv
import os

load_dotenv()

DATABASE_URL = os.getenv("DATABASE_URL")
# from authorization.config import SQLALCHEMY_DATABASE_URL

# DATABASE_URL = "mysql+pymysql://root:insecure@127.0.0.1:3306/fastapi"
# 💡 Update this string to link your code directly to your fresh Postgres database sandbox:
# DATABASE_URL = "postgresql://admin:insecure@127.0.0.1:5432/simulation"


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

# TODO this file should be removed to either the top level or a config folder
import os
from dotenv import load_dotenv  # 💡 MUST BE IMPORTED

load_dotenv()

# Pull the string from .env
DATABASE_URL = os.getenv("DATABASE_URL")
SECRET_KEY = os.getenv("SECRET_KEY")
ALGORITHM = os.getenv("ALGORITHM")
ACCESS_TOKEN_EXPIRE_MINUTES = int(os.getenv("ACCESS_TOKEN_EXPIRE_MINUTES", "60"))
API_KEY = os.getenv("API_KEY")

#  old code
# import os
# from configparser import ConfigParser

# config = ConfigParser()
# config.read('config.cfg')

# BASE_DIR = os.path.dirname(os.path.abspath(__file__))
# UPLOAD_DIR = os.path.join(BASE_DIR, "uploads")
# SQLALCHEMY_DATABASE_URL= "sqlite:///./sql_app.db"

import os
from dotenv import load_dotenv  # 💡 MUST BE IMPORTED

load_dotenv()

# Pull the string from .env
DATABASE_URL = os.getenv("DATABASE_URL")
SECRET_KEY = os.getenv("SECRET_KEY")
ALGORITHM = os.getenv("ALGORITHM")
ACCESS_TOKEN_EXPIRE_MINUTES = int(os.getenv("ACCESS_TOKEN_EXPIRE_MINUTES", "60"))
API_KEY = os.getenv("API_KEY")

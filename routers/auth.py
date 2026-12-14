from fastapi import APIRouter, Depends, HTTPException, logger, status
from pydantic import BaseModel
from sqlalchemy.orm import Session
from report.custom_log import logger

# 1. IMPORT YOUR NATIVE DATABASE DEPENDENCY AND USER MODEL
# Adjust these paths to match your actual database configuration/models
from database.database import get_session
from models.models import User

# Define the isolated /auth prefix namespace
router = APIRouter(prefix="/auth", tags=["Authentication"])

# =================================================================
# PYDANTIC SCHEMAS (DATA VALIDATION)
# =================================================================


class AuthPayload(BaseModel):
    username: str
    email: str | None = None
    password: str


class LoginResponse(BaseModel):
    status: str
    username: str
    api_key: str


# =================================================================
# ROUTE HANDLERS
# =================================================================


@router.post("/register", status_code=status.HTTP_201_CREATED)
async def register_user(payload: AuthPayload, session: Session = Depends(get_session)):
    """
    Registers a new user from the Go front end.
    Utilises the native get_session dependency to interact with the database.
    """
    logger.info(f"Attempting to register new user: {payload.username}")
    # 1. Check if the username is already taken using your session parameter
    existing_user = (
        session.query(User).filter(User.username == payload.username).first()
    )
    if existing_user:
        logger.warning(
            f"Attempted registration with taken username: {payload.username}"
        )
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST, detail="Username is already taken."
        )

    # 2. Instantiate the new user (auto-generates api_key behind the scenes)
    new_user = User(
        username=payload.username, current_simulation_id=0, is_locked=False, role="user"
    )

    # 3. Securely hash the plain text password via Passlib
    logger.info(f"Hashing password for new user: {payload.username}")
    new_user.set_password(payload.password)

    # 4. Save the record to the database via the active session context
    try:
        session.add(new_user)
        session.commit()
    except Exception as e:
        session.rollback()
        logger.error(
            f"Database exception occurred while registering user {payload.username}: {e}"
        )
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail=f"Failed to create user record due to a database exception: {e}",
        )

    return {"message": "User registered successfully", "username": new_user.username}


@router.post("/login", response_model=LoginResponse)
async def login_user(payload: AuthPayload, session: Session = Depends(get_session)):
    """
    Verifies user credentials using the native session engine.
    Returns the hidden API Key directly back to the Go server session proxy.
    """

    logger.info(f"Attempting login for user: {payload.username}")
    # 1. Search for the user record using the session parameter
    user = session.query(User).filter(User.username == payload.username).first()

    # 2. Verify existence and run the Passlib cryptographic hash check
    if not user or not user.verify_password(payload.password):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid username or password.",
        )

    if user.is_locked:
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="This account has been locked by an administrator.",
        )

    # 3. Safely pass back the API Key to the Go session manager
    return {
        "status": "authenticated",
        "username": user.username,
        "api_key": user.api_key,
    }

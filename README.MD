# Simulation-api, version 16.0

This supersedes all earlier versions, some of which are still public for reference but are no longer maintained.

## This is an API provider for the simulation of a capitalist economy
- You can see the results in a browser using Swagger.
- Or you can view more meaningful representations using a front end.
- This version contains a primitive Excel frontend, in the `Excel-frontend` folder.
- Or you can use the front end at `www.github.com/axfreeman/capitalism-simulation-client-16.0`. This is recommended.
- That said, the whole point of having an API is that you can make your own frontend. So you can use the API without accepting my front end.

## The general idea
- Everything that explains this project is in the `DOCS` folder. Some of this (at 23/12/26) is out of date.

## Installation and use, brief suggestions

To install, create a virtual environment (assuming you want one) and install dependencies from `requirements.txt`.

### 1. Notes on Configuring `.env`

Create a `.env` file in the API root (next to `main.py`). At a minimum, set your PostgreSQL connection string and the bootstrap admin credentials:

```env
DATABASE_URL=postgresql://admin:your_password@127.0.0.1:5432/simulation
ADMIN_PASSWORD_HASH='$2b$12$your_bcrypt_hash_here'
ADMIN_API_KEY=your_admin_api_key

```

A sample `.env` file is provided in `.env.example`

create `.env` in the root directory and copy `.env.example` into it. Then edit to contain your own parameters

Guidelines:

## SECRET_KEY (64 hex chars)
```
 python3 -c "import secrets; print(secrets.token_hex(32))"
```

## ADMIN_PASSWORD_HASH (keep single quotes around it in .env!)
```
 python3 -c "import bcrypt; print(bcrypt.hashpw(b'CHANGE_ME', bcrypt.gensalt()).decode())"
```

## API_KEY and ADMIN_API_KEY
```
 python3 -c "import secrets; print(secrets.token_hex(16))"
```

## Seeding the database

The file `templates_seed.json` contains six standard templates. The first four have been provisionally tested. Still working on the last two. To load the templates, a standalone CLI command is provided in the `scripts` folder. It is called `seed_templates.py`

To run it, use the following command from the command line:

```
python3 -m scripts.seed_templates seed
```

## start with the command below
uvicorn main:app --host 0.0.0.0 --port 8000
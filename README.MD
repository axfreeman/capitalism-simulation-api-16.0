# Simulation-api, version 16.0

This supersedes all earlier versions, some of which are still public for reference but are no longer maintained. 

## This is an api provider for the simulation of a capitalist economy 
* You can see the results in a browser using Swagger.  
    
* Or you can view more meaningful representations using a front end.  
* This version contains a primitive Excel frontend, in the 'Excel-frontend' folder.
    
* Or you can use the front end at www.github.com/axfreeman/capitalism-simulation-client-16.0. This is recommended.  
  
* That said, the whole point of having an API is that you can make your own frontend. So you can use the API without accepting my front end.  

## The general idea
* Everything that explains this project is in the DOCS folder. Some of this is out of date. 

## Installation and use, brief suggestions  

To install, create virtual environment (assuming you want one) and pip install from ``requirements.txt``  

Runs with ``uvicorn app:main `` but could be adapted to any other server.  

To see the endpoints enter http://localhost:8000/docs (or use whichever port you created).  

This invokes the Swagger interface which tells you most of what you need to know.  

## Initializing a Fresh Database (Templates & Admin User)

You will need to create a postgres database and plug the details into the .env file in the root directory.

You can populate it by running this command:

 python -m scripts.seed_templates seed

This loads a portable bundle of base `TEMPLATE` simulations at `seeds/templates_seed.json` 

### 1. Notes on Configuring `.env`

In your `.env` file (at the API root next to `main.py`), set your database URL and bootstrap admin credentials:

```env
 DATABASE_URL=postgresql://admin:your_password@127.0.0.1:5432/simulation
 ADMIN_PASSWORD_HASH='$2b$12$your_bcrypt_hash_here'
 ADMIN_API_KEY=your_admin_api_key
```

### 2. Notes on configuring templates

In general, templates are quite hard to construct because they need to be internally consistent. 
This is a 'work in progress'. But if you feel brave, you can either replace the supplied seed file
or point the seed CLI to a new location, thus:

 python -m scripts.seed_templates seed --file path/to/your_seed.json

### 3. What this does (hopefully):

What it does: Creates the admin user from .env if missing, then inserts all TEMPLATE simulations from the JSON file.

Idempotent: Re-running the command skips templates whose name already exists.

Verify: The command prints a JSON summary listing "created", "replaced", and "skipped" template names.
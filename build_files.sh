#!/bin/bash

echo "BUILD START"

# Create a virtual environment (optional but recommended for some environments)
# python3.12 -m venv venv
# source venv/bin/activate

# Install dependencies
python3.12 -m pip install -r requirements.txt

# Gather static files
python3.12 manage.py collectstatic --noinput

# Run migrations (Note: This requires POSTGRES_URL to be set)
python3.12 manage.py migrate --noinput

echo "BUILD END"

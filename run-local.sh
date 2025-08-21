#!/bin/bash

# Start the backend server
cd backend
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
uvicorn main:app --reload --port 8000 &

# Start the frontend server
cd ../frontend
npm install
npm start 
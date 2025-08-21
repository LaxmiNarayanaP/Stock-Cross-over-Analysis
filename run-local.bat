@echo off

REM Start the backend server in a new window
start cmd /k "cd backend && python -m venv venv && call venv\Scripts\activate && pip install -r requirements.txt && uvicorn main:app --reload --port 8000"

REM Start the frontend server in a new window
start cmd /k "cd frontend && npm install && npm start" 
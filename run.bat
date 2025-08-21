@echo off

REM Start the backend server
cd backend
python -m venv venv
call venv\Scripts\activate
pip install -r requirements.txt
start cmd /k "uvicorn main:app --reload --port 8000"

REM Start the frontend server
cd ../frontend
call npm install
call npm start 
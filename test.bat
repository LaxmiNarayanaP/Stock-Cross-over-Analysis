@echo off

REM Test backend
echo Testing backend...
cd backend
python -c "import fastapi; import yfinance; import pandas; import sqlalchemy; print('Backend dependencies installed successfully')"

REM Test frontend
echo Testing frontend...
cd ../frontend
npm list react react-dom react-router-dom axios chart.js react-chartjs-2 @tailwindcss/forms

echo All tests completed! 
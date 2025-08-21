# Stock Market Analyzer

A full-stack web application for analyzing Indian stock market data and detecting key technical indicators like Golden Cross and Death Cross patterns.

## Features

- Historical stock data analysis for Indian companies
- Technical indicator detection (Golden Cross, Death Cross)
- Interactive line charts with moving average overlays
- Crossover event detection and visualization
- CSV/PDF export functionality
- User authentication and analysis history
- Responsive design with modern UI

## Tech Stack

### Frontend
- React.js
- TailwindCSS
- Chart.js (for interactive charts)
- Axios (for API calls)

### Backend
- FastAPI
- Python
- yfinance (for stock data)
- pandas (for data analysis)
- SQLAlchemy (for database)
- JWT (for authentication)

## Project Structure

```
stock-market-analyzer/
├── frontend/           # React frontend
├── backend/           # FastAPI backend
└── README.md
```

## Getting Started

### Prerequisites
- Node.js (v14 or higher)
- Python (v3.8 or higher)
- npm/yarn
- pip

### Installation

1. Clone the repository
2. Install frontend dependencies:
   ```bash
   cd frontend
   npm install
   ```
3. Install backend dependencies:
   ```bash
   cd backend
   pip install -r requirements.txt
   ```

### Running the Application

1. Start the backend server:
   ```bash
   cd backend
   uvicorn main:app --reload
   ```

2. Start the frontend development server:
   ```bash
   cd frontend
   npm start
   ```

## API Documentation

The backend API documentation will be available at `http://localhost:8000/docs` when the server is running.

## License

MIT 
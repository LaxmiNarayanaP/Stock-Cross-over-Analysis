# Deployment Guide

This guide will help you deploy the Stock Market Analyzer application to production.

## Prerequisites

1. GitHub account
2. Vercel account (for frontend)
3. Render account (for backend)
4. Git installed locally

## Backend Deployment (Render)

1. Push your code to GitHub:
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin <your-github-repo-url>
   git push -u origin main
   ```

2. Deploy to Render:
   - Go to [Render Dashboard](https://dashboard.render.com/)
   - Click "New +" and select "Web Service"
   - Connect your GitHub repository
   - Select the repository containing the backend code
   - Configure the service:
     - Name: stock-market-analyzer-backend
     - Environment: Python
     - Build Command: `pip install -r requirements.txt`
     - Start Command: `uvicorn main:app --host 0.0.0.0 --port $PORT`
   - Add environment variables:
     - `DATABASE_URL`: Your PostgreSQL database URL
     - `SECRET_KEY`: A secure random string
     - `ALGORITHM`: HS256
     - `ACCESS_TOKEN_EXPIRE_MINUTES`: 30
     - `BACKEND_CORS_ORIGINS`: Your frontend URL
   - Click "Create Web Service"

## Frontend Deployment (Vercel)

1. Deploy to Vercel:
   - Go to [Vercel Dashboard](https://vercel.com/dashboard)
   - Click "New Project"
   - Import your GitHub repository
   - Configure the project:
     - Framework Preset: Create React App
     - Root Directory: frontend
     - Build Command: `npm run build`
     - Output Directory: build
   - Add environment variables:
     - `REACT_APP_API_URL`: Your backend URL (e.g., https://stock-market-analyzer-backend.onrender.com)
   - Click "Deploy"

## Database Setup

1. Create a PostgreSQL database:
   - Go to [Render Dashboard](https://dashboard.render.com/)
   - Click "New +" and select "PostgreSQL"
   - Choose a name and region
   - Click "Create Database"
   - Copy the database URL

2. Update backend environment variables:
   - In Render dashboard, go to your backend service
   - Update the `DATABASE_URL` with your PostgreSQL URL

## Post-Deployment Steps

1. Verify the deployment:
   - Frontend: Visit your Vercel deployment URL
   - Backend: Visit your Render deployment URL + /docs
   - Test the API endpoints

2. Set up custom domains (optional):
   - In Vercel: Add your domain in the project settings
   - In Render: Add your domain in the service settings
   - Update CORS settings accordingly

## Monitoring and Maintenance

1. Monitor your applications:
   - Vercel: Check deployment logs and analytics
   - Render: Monitor service health and logs

2. Regular maintenance:
   - Keep dependencies updated
   - Monitor database usage
   - Check for any security updates

## Troubleshooting

Common issues and solutions:

1. CORS errors:
   - Verify `BACKEND_CORS_ORIGINS` includes your frontend URL
   - Check for trailing slashes in URLs

2. Database connection issues:
   - Verify `DATABASE_URL` is correct
   - Check if the database is running
   - Ensure proper network access

3. Build failures:
   - Check build logs in Vercel/Render
   - Verify all dependencies are correctly specified
   - Ensure environment variables are properly set

For additional support, please refer to:
- [Vercel Documentation](https://vercel.com/docs)
- [Render Documentation](https://render.com/docs)
- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [React Documentation](https://reactjs.org/docs/getting-started.html) 
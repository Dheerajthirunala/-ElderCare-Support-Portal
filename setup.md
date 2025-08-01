# ElderCare Support - Setup Guide

## Database Issues Fixed

### 1. MongoDB Configuration
The backend now has improved database connection handling:
- Better error messages and connection options
- Graceful fallback when MongoDB is not available
- Health check endpoint to monitor database status

### 2. Environment Variables
Create a `.env` file in the backend directory with:
```
MONGO_URI=mongodb://localhost:27017/eldercare
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
JWT_EXPIRE=30d
PORT=5000
HOST=127.0.0.1
NODE_ENV=development
CORS_ORIGIN=http://localhost:5173
```

### 3. Frontend Environment
Create a `.env` file in the root directory with:
```
VITE_API_URL=http://localhost:5000/api
VITE_APP_NAME=ElderCare Support
VITE_APP_VERSION=1.0.0
```

## Frontend Issues Fixed

### 1. API Integration
- Added real API calls with fallback to demo mode
- Proper error handling for network issues
- Automatic backend health checking

### 2. Authentication
- Real JWT token handling
- Demo mode when backend is unavailable
- Proper logout functionality

### 3. Data Management
- Real-time data synchronization with backend
- Local state fallback for offline functionality
- Proper error boundaries

## Quick Start

1. **Install MongoDB** (if not already installed):
   - Download from https://www.mongodb.com/try/download/community
   - Or use MongoDB Atlas (cloud service)

2. **Install Dependencies**:
   ```bash
   npm install
   cd backend && npm install
   ```

3. **Start the Application**:
   ```bash
   npm run dev
   ```

## Demo Mode
If MongoDB is not available, the application will automatically switch to demo mode:
- Uses local storage for data
- Simulates API responses
- All functionality works without database

## Health Check
Visit `http://localhost:5000/api/health` to check backend and database status.

## Troubleshooting

### Database Connection Issues
1. Ensure MongoDB is running: `mongod`
2. Check if port 27017 is available
3. Verify the connection string in `.env`

### Frontend Issues
1. Check browser console for errors
2. Verify API URL in environment variables
3. Clear browser cache and localStorage

### Backend Issues
1. Check logs in `backend/logs/`
2. Verify all dependencies are installed
3. Ensure port 5000 is available 
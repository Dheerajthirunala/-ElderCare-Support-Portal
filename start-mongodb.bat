@echo off
setlocal enabledelayedexpansion

echo 🚀 CareConnect Platform - MongoDB Atlas Edition
echo ==================================================
echo.

echo 🔧 Step 1: Setting up environment...
if exist backend\env.development (
    echo ✅ Environment file exists
) else (
    echo ❌ Environment file missing
    echo Please ensure backend\env.development exists
    pause
    exit /b 1
)

echo.
echo 🔧 Step 2: Installing backend dependencies...
cd backend
if exist node_modules (
    echo ✅ Backend dependencies installed
) else (
    echo 🔄 Installing backend dependencies...
    npm install
    if %errorlevel% neq 0 (
        echo ❌ Failed to install backend dependencies
        pause
        exit /b 1
    )
)
cd ..

echo.
echo 🔧 Step 3: Installing frontend dependencies...
if exist node_modules (
    echo ✅ Frontend dependencies installed
) else (
    echo 🔄 Installing frontend dependencies...
    npm install
    if %errorlevel% neq 0 (
        echo ❌ Failed to install frontend dependencies
        pause
        exit /b 1
    )
)

echo.
echo 🔧 Step 4: Testing MongoDB Atlas connection...
cd backend
node test-db.js
if %errorlevel% neq 0 (
    echo ❌ MongoDB Atlas connection failed
    echo Please check your connection string and network
    pause
    exit /b 1
)
cd ..

echo.
echo 🔧 Step 5: Starting servers...
echo.

echo 🖥️ Starting backend server...
cd backend
start "Backend Server" cmd /k "npm start"
cd ..

echo.
echo 🌐 Starting frontend server...
start "Frontend Server" cmd /k "npm run dev"

echo.
echo ==================================================
echo 🎉 Application Starting with MongoDB Atlas!
echo ==================================================
echo.
echo 📍 Frontend: http://localhost:5173
echo 📍 Backend: http://localhost:5000
echo 📍 Health Check: http://localhost:5000/api/health
echo 📍 MongoDB Atlas: Connected
echo.
echo ⏳ Please wait 10-15 seconds for servers to start...
echo.
echo 💡 Demo Users:
echo    Elder: sarah.johnson@example.com / password123
echo    Volunteer: david.chen@example.com / password123
echo    Admin: admin@careconnect.com / password123
echo.
echo ==================================================
echo.
pause 
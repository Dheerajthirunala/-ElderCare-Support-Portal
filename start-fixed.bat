@echo off
setlocal enabledelayedexpansion

echo 🚀 CareConnect Platform - Fixed Startup
echo ==================================================
echo.

echo 🔧 Step 1: Creating environment files...
echo.

REM Copy backend environment file
if exist backend\env.example (
    copy backend\env.example backend\.env >nul 2>&1
    echo ✅ Created backend .env file
) else (
    echo ❌ backend\env.example not found
)

REM Copy frontend environment file
if exist env.example (
    copy env.example .env >nul 2>&1
    echo ✅ Created frontend .env file
) else (
    echo ❌ env.example not found
)

echo.
echo 🔧 Step 2: Stopping any existing Node.js processes...
taskkill /f /im node.exe >nul 2>&1
echo ✅ Stopped existing processes

echo.
echo 🔧 Step 3: Starting backend server...
cd backend
start "Backend Server" cmd /k "npm start"
cd ..
echo ✅ Backend server starting...

echo.
echo 🔧 Step 4: Starting frontend server...
start "Frontend Server" cmd /k "npm run dev"
echo ✅ Frontend server starting...

echo.
echo ==================================================
echo 🎉 Application Starting...
echo ==================================================
echo.
echo 📍 Frontend: http://localhost:5173
echo 📍 Backend: http://localhost:5000
echo 📍 Health Check: http://localhost:5000/api/health
echo.
echo ⏳ Please wait 10-15 seconds for servers to start...
echo.
echo 💡 If Chrome doesn't open automatically:
echo    • Open Chrome manually
echo    • Go to: http://localhost:5173
echo.
echo ==================================================
echo.
pause 
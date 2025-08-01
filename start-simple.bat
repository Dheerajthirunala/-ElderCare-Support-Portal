@echo off
echo 🚀 CareConnect Platform - Quick Start
echo ======================================
echo.

echo 🔧 Setting up environment...
call setup-env-improved.bat
if errorlevel 1 (
    echo ❌ Environment setup failed
    pause
    exit /b 1
)

echo.
echo 🛑 Stopping any existing processes...
taskkill /f /im node.exe >nul 2>&1
echo ✅ Stopped existing processes

echo.
echo 🚀 Starting backend server...
cd backend
start "Backend Server" cmd /k "npm start"
cd ..

echo.
echo ⏳ Waiting for backend to start...
timeout /t 3 /nobreak >nul

echo.
echo 🚀 Starting frontend development server...
start "Frontend Server" cmd /k "npm run dev"

echo.
echo ======================================
echo ✅ Application started successfully!
echo ======================================
echo.
echo 📍 Frontend: http://localhost:5173
echo 📍 Backend: http://localhost:5000
echo 📍 Health Check: http://localhost:5000/api/health
echo.
echo 💡 Demo Users:
echo    • Elder: elder@demo.com / demo123
echo    • Volunteer: volunteer@demo.com / demo123
echo    • Admin: admin@demo.com / demo123
echo.
echo 🛑 To stop all servers, close the command windows
echo.
pause 
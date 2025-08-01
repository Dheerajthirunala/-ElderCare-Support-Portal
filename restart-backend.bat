@echo off
echo 🔄 Restarting Backend Server...
echo.

REM Kill existing Node.js processes
taskkill /f /im node.exe >nul 2>&1
echo ✅ Killed existing Node.js processes

REM Wait a moment
timeout /t 2 /nobreak >nul

REM Start backend server
echo 🚀 Starting backend server...
cd backend
start "Backend Server" cmd /k "npm run dev"
cd ..

echo.
echo ✅ Backend server restarted!
echo 📍 Backend: http://localhost:5000
echo 📍 Health Check: http://localhost:5000/api/health
echo.
echo 💡 The CORS issue should now be fixed
echo 💡 Try refreshing your frontend page
echo.
pause 
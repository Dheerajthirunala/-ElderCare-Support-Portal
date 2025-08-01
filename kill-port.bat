@echo off
echo 🔧 Killing processes on port 5174...
echo.

echo 📋 Finding processes using port 5174...
netstat -ano | findstr :5174

echo.
echo 🚫 Killing processes...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :5174') do (
    echo Killing process ID: %%a
    taskkill /PID %%a /F
)

echo.
echo ✅ Port 5174 should now be free
echo.
echo 🚀 You can now start the development server:
echo    npm run dev
echo.
pause 
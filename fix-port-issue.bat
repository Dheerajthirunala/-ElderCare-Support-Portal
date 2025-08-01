@echo off
echo 🔧 Fixing Port 5174 Issue
echo =========================
echo.

echo 📋 Step 1: Checking what's using port 5174...
netstat -ano | findstr :5174

echo.
echo 🔧 Step 2: Killing processes on port 5174...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :5174') do (
    echo Killing process ID: %%a
    taskkill /PID %%a /F 2>nul
)

echo.
echo 🔧 Step 3: Waiting 2 seconds for processes to close...
timeout /t 2 /nobreak >nul

echo.
echo 🔧 Step 4: Checking if port is now free...
netstat -ano | findstr :5174

if %errorlevel% equ 0 (
    echo ❌ Port 5174 is still in use
    echo.
    echo 💡 Trying alternative ports...
    echo.
    echo Option 1: Use port 3000
    echo    npm run dev:3000
    echo.
    echo Option 2: Use port 8080
    echo    npm run dev:8080
    echo.
    echo Option 3: Use port 4000
    echo    npm run dev:4000
    echo.
    echo Option 4: Manually kill the process
    echo    Run: taskkill /F /IM node.exe
    echo.
) else (
    echo ✅ Port 5174 is now free!
    echo.
    echo 🚀 Starting development server...
    npm run dev
)

echo.
echo 💡 If you still have issues:
echo    1. Run: taskkill /F /IM node.exe
echo    2. Run: npm run dev:3000
echo    3. Or use: start-dev-different-port.bat
echo.
pause 
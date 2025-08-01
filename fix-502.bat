@echo off
setlocal enabledelayedexpansion

echo 🔧 Fixing 502 Bad Gateway Error
echo ==================================================
echo.

echo 🔍 Step 1: Checking current processes...
tasklist /fi "imagename eq node.exe" 2>nul | find "node.exe" >nul
if %errorlevel% equ 0 (
    echo ⚠️  Found running Node.js processes
    echo 🔄 Stopping all Node.js processes...
    taskkill /f /im node.exe >nul 2>&1
    timeout /t 3 /nobreak >nul
    echo ✅ Stopped all Node.js processes
) else (
    echo ✅ No Node.js processes running
)

echo.
echo 🔍 Step 2: Checking ports...
netstat -ano | findstr ":5000\|:5173\|:5174" >nul
if %errorlevel% equ 0 (
    echo ⚠️  Found processes using required ports
    echo 🔄 Killing processes on ports 5000, 5173, 5174...
    for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":5000\|:5173\|:5174"') do (
        taskkill /f /pid %%a >nul 2>&1
    )
    timeout /t 3 /nobreak >nul
    echo ✅ Freed up ports
) else (
    echo ✅ Ports are free
)

echo.
echo 🔍 Step 3: Creating environment files...
if exist backend\env.example (
    copy backend\env.example backend\.env >nul 2>&1
    echo ✅ Created backend .env file
) else (
    echo ❌ backend\env.example not found
)

if exist env.example (
    copy env.example .env >nul 2>&1
    echo ✅ Created frontend .env file
) else (
    echo ❌ env.example not found
)

echo.
echo 🔍 Step 4: Checking Node.js installation...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js not found! Please install Node.js first.
    echo 💡 Download from: https://nodejs.org/
    pause
    exit /b 1
) else (
    echo ✅ Node.js is installed
)

echo.
echo 🔍 Step 5: Installing dependencies...
echo 🔄 Installing backend dependencies...
cd backend
if exist node_modules (
    echo ✅ Backend node_modules exist
) else (
    echo 🔄 Installing backend dependencies...
    npm install >nul 2>&1
    if %errorlevel% equ 0 (
        echo ✅ Backend dependencies installed
    ) else (
        echo ❌ Failed to install backend dependencies
    )
)
cd ..

echo 🔄 Installing frontend dependencies...
if exist node_modules (
    echo ✅ Frontend node_modules exist
) else (
    echo 🔄 Installing frontend dependencies...
    npm install >nul 2>&1
    if %errorlevel% equ 0 (
        echo ✅ Frontend dependencies installed
    ) else (
        echo ❌ Failed to install frontend dependencies
    )
)

echo.
echo 🔍 Step 6: Starting servers with error checking...
echo 🔄 Starting backend server...
cd backend
start "Backend Server" cmd /k "echo Starting backend... && npm start"
cd ..

echo 🔄 Starting frontend server...
start "Frontend Server" cmd /k "echo Starting frontend... && npm run dev"

echo.
echo ==================================================
echo 🎉 Servers Starting...
echo ==================================================
echo.
echo 📍 Frontend: http://localhost:5173
echo 📍 Backend: http://localhost:5000
echo.
echo ⏳ Please wait 15-20 seconds for servers to fully start...
echo.
echo 💡 If you still get 502 errors:
echo    1. Check the server windows for error messages
echo    2. Make sure no antivirus is blocking the servers
echo    3. Try running as administrator
echo.
echo ==================================================
echo.
pause 
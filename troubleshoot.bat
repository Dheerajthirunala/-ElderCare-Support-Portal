@echo off
echo 🔍 ElderCare Support Portal Troubleshooting
echo ==========================================
echo.

echo 📋 Checking system requirements...
echo.

REM Check Node.js
echo Checking Node.js...
node --version
if errorlevel 1 (
    echo ❌ Node.js not found or not in PATH
    echo 💡 Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
) else (
    echo ✅ Node.js found
)

echo.

REM Check npm
echo Checking npm...
npm --version
if errorlevel 1 (
    echo ❌ npm not found or not in PATH
    pause
    exit /b 1
) else (
    echo ✅ npm found
)

echo.

REM Check for .env files
echo Checking environment files...
if exist .env (
    echo ✅ Frontend .env exists
) else (
    echo ❌ Frontend .env missing
    if exist env.example (
        echo 💡 Creating from template...
        copy env.example .env >nul 2>&1
        echo ✅ Created frontend .env
    ) else (
        echo ❌ env.example not found
    )
)

if exist backend\.env (
    echo ✅ Backend .env exists
) else (
    echo ❌ Backend .env missing
    if exist backend\env.example (
        echo 💡 Creating from template...
        copy backend\env.example backend\.env >nul 2>&1
        echo ✅ Created backend .env
    ) else (
        echo ❌ backend\env.example not found
    )
)

echo.

REM Check dependencies
echo Checking dependencies...
if exist node_modules (
    echo ✅ Frontend dependencies installed
) else (
    echo ❌ Frontend dependencies missing
    echo 💡 Run: npm install
)

if exist backend\node_modules (
    echo ✅ Backend dependencies installed
) else (
    echo ❌ Backend dependencies missing
    echo 💡 Run: cd backend && npm install
)

echo.

REM Check for running processes
echo Checking for running Node.js processes...
tasklist /fi "imagename eq node.exe" 2>nul | find /i "node.exe" >nul
if errorlevel 1 (
    echo ℹ️ No Node.js processes running
) else (
    echo ⚠️ Node.js processes found:
    tasklist /fi "imagename eq node.exe"
    echo 💡 These might be blocking ports
)

echo.

REM Check ports
echo Checking ports...
netstat -an | findstr ":5000" >nul
if errorlevel 1 (
    echo ✅ Port 5000 is free
) else (
    echo ⚠️ Port 5000 is in use
)

netstat -an | findstr ":5173" >nul
if errorlevel 1 (
    echo ✅ Port 5173 is free
) else (
    echo ⚠️ Port 5173 is in use
)

echo.

echo 🚀 Quick start options:
echo 1. Try start-simple.bat (simpler version)
echo 2. Start manually: cd backend && npm run dev
echo 3. Start manually: npm run dev
echo 4. Kill all Node.js processes and try again
echo.

set /p choice="Enter your choice (1-4): "

if "%choice%"=="1" (
    call start-simple.bat
) else if "%choice%"=="2" (
    cd backend
    npm run dev
) else if "%choice%"=="3" (
    npm run dev
) else if "%choice%"=="4" (
    taskkill /f /im node.exe >nul 2>&1
    echo ✅ Killed all Node.js processes
    echo 💡 Now try running start.bat again
    pause
) else (
    echo Invalid choice
    pause
) 
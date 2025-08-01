@echo off
setlocal enabledelayedexpansion

REM =============================
REM ElderCare Support Portal - Enhanced Start Script
REM =============================

echo.
echo 🚀 Starting ElderCare Support Portal...
echo 📅 %date% %time%
echo.

REM Check for .env files and create if missing
echo 🔍 Checking environment files...

if not exist .env (
    echo ⚠️ Frontend .env file not found! Creating from template...
    if exist env.example (
        copy env.example .env >nul 2>&1
        echo ✅ Created frontend .env file
    ) else (
        echo ❌ env.example not found! Creating basic .env file...
        echo # ElderCare Support Portal - Frontend Environment > .env
        echo VITE_API_URL=http://localhost:5000 >> .env
        echo VITE_API_TIMEOUT=10000 >> .env
        echo VITE_APP_NAME=ElderCare Support Portal >> .env
        echo VITE_APP_VERSION=1.0.0 >> .env
        echo ✅ Created basic frontend .env file
    )
) else (
    echo ✅ Frontend .env file found
)

if not exist backend\.env (
    echo ⚠️ Backend .env file not found! Creating from template...
    if exist backend\env.development (
        copy backend\env.development backend\.env >nul 2>&1
        echo ✅ Created backend .env file from env.development
    ) else if exist backend\env.example (
        copy backend\env.example backend\.env >nul 2>&1
        echo ✅ Created backend .env file from env.example
    ) else (
        echo ❌ No backend environment template found! Creating basic .env file...
        echo PORT=5000 > backend\.env
        echo MONGODB_URI=mongodb+srv://eldercare_admin:password@123@cluster0.tfgdp5j.mongodb.net/eldercare >> backend\.env
        echo JWT_SECRET=your-secret-key-change-in-production >> backend\.env
        echo NODE_ENV=development >> backend\.env
        echo ✅ Created basic backend .env file
    )
) else (
    echo ✅ Backend .env file found
)

REM Check if Node.js is installed
echo 🔍 Checking Node.js installation...
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js is not installed or not in PATH
    echo 💡 Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
) else (
    for /f "tokens=*" %%i in ('node --version') do set NODE_VERSION=%%i
    echo ✅ Node.js found: %NODE_VERSION%
)

REM Check if npm is installed
echo 🔍 Checking npm installation...
npm --version >nul 2>&1
if errorlevel 1 (
    echo ❌ npm is not installed or not in PATH
    pause
    exit /b 1
) else (
    for /f "tokens=*" %%i in ('npm --version') do set NPM_VERSION=%%i
    echo ✅ npm found: %NPM_VERSION%
)

REM Kill any existing Node.js processes to free up ports
echo 🔄 Checking for existing Node.js processes...
taskkill /f /im node.exe >nul 2>&1
if errorlevel 1 (
    echo ℹ️ No existing Node.js processes found
) else (
    echo ✅ Killed existing Node.js processes
)

REM Check and kill processes on specific ports (optional)
echo 🔍 Checking for processes on required ports...
powershell -Command "Get-NetTCPConnection -LocalPort 5000 -ErrorAction SilentlyContinue | ForEach-Object { Stop-Process -Id $_.OwningProcess -Force -ErrorAction SilentlyContinue }" >nul 2>&1
powershell -Command "Get-NetTCPConnection -LocalPort 5173 -ErrorAction SilentlyContinue | ForEach-Object { Stop-Process -Id $_.OwningProcess -Force -ErrorAction SilentlyContinue }" >nul 2>&1
powershell -Command "Get-NetTCPConnection -LocalPort 5174 -ErrorAction SilentlyContinue | ForEach-Object { Stop-Process -Id $_.OwningProcess -Force -ErrorAction SilentlyContinue }" >nul 2>&1

REM Install frontend dependencies if needed
echo 📦 Checking frontend dependencies...
if not exist node_modules (
    echo 📦 Installing frontend dependencies...
    npm install
    if errorlevel 1 (
        echo ❌ Failed to install frontend dependencies
        pause
        exit /b 1
    )
    echo ✅ Frontend dependencies installed
) else (
    echo ✅ Frontend dependencies found
)

REM Install backend dependencies if needed
echo 📦 Checking backend dependencies...
if not exist backend\node_modules (
    echo 📦 Installing backend dependencies...
    cd backend
    npm install
    if errorlevel 1 (
        echo ❌ Failed to install backend dependencies
        pause
        exit /b 1
    )
    cd ..
    echo ✅ Backend dependencies installed
) else (
    echo ✅ Backend dependencies found
)

REM Create logs directory if it doesn't exist
if not exist logs mkdir logs

REM Start backend server with enhanced logging
echo 🚀 Starting backend server...
cd backend
start "Backend Server" cmd /k "echo [%date% %time%] Starting backend server... && npm run dev"
cd ..

REM Wait for backend to start and check health
echo ⏳ Waiting for backend to start...
timeout /t 8 /nobreak >nul

REM Check if backend is responding (optional)
echo 🔍 Checking backend health...
powershell -Command "try { Invoke-WebRequest -Uri 'http://127.0.0.1:5000/api/health' -TimeoutSec 5 | Out-Null; Write-Host 'Backend is responding' } catch { Write-Host 'Backend health check failed, but continuing...' }" >nul 2>&1
if errorlevel 1 (
    echo ⚠️ Backend health check failed, but continuing...
) else (
    echo ✅ Backend is responding
)

REM Start frontend (Vite/React) with enhanced logging
echo 🚀 Starting frontend server...
start "Frontend Server" cmd /k "echo [%date% %time%] Starting frontend server... && npm run dev"

REM Wait for frontend to start
echo ⏳ Waiting for frontend to start...
timeout /t 8 /nobreak >nul

REM Check if frontend is responding (try multiple ports)
echo 🔍 Checking frontend availability...
set FRONTEND_PORT=5173
powershell -Command "try { Invoke-WebRequest -Uri 'http://127.0.0.1:5173' -TimeoutSec 3 | Out-Null; Write-Host 'Frontend responding on 5173' } catch { try { Invoke-WebRequest -Uri 'http://127.0.0.1:5174' -TimeoutSec 3 | Out-Null; Write-Host 'Frontend responding on 5174'; $env:FRONTEND_PORT='5174' } catch { Write-Host 'Frontend check failed on both ports' } }" >nul 2>&1

REM Try to detect which port the frontend is actually running on
netstat -an | findstr :5173 >nul 2>&1
if not errorlevel 1 (
    set FRONTEND_PORT=5173
    echo ✅ Frontend detected on port 5173
) else (
    netstat -an | findstr :5174 >nul 2>&1
    if not errorlevel 1 (
        set FRONTEND_PORT=5174
        echo ✅ Frontend detected on port 5174
    ) else (
        echo ⚠️ Frontend port detection failed, defaulting to 5173
        set FRONTEND_PORT=5173
    )
)

REM Open browser to frontend
echo 🌐 Opening browser on port %FRONTEND_PORT%...
start http://127.0.0.1:%FRONTEND_PORT%

REM Display final status
echo.
echo ==========================================
echo 🎉 ElderCare Support Portal is starting!
echo ==========================================
echo.
echo 📍 Backend: http://127.0.0.1:5000
echo 📍 Frontend: http://127.0.0.1:%FRONTEND_PORT%
echo 📍 Health Check: http://127.0.0.1:5000/api/health
echo.
echo 💡 The app will work in demo mode if MongoDB is not available
echo 💡 Check the console windows for any error messages
echo 💡 If ports are busy, the script automatically kills existing processes
echo.
echo 📋 Quick Commands:
echo    - Kill all processes: taskkill /f /im node.exe
echo    - Check backend: curl http://127.0.0.1:5000/api/health
echo    - Check frontend: curl http://127.0.0.1:%FRONTEND_PORT%
echo.
echo ==========================================
echo.
pause
endlocal 
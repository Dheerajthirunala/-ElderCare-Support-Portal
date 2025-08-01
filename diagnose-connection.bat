@echo off
setlocal enabledelayedexpansion

echo 🔍 ElderCare Connection Diagnostic Tool
echo ======================================
echo.

echo 📋 Step 1: Check if Node.js processes are running
echo ------------------------------------------------
tasklist /fi "imagename eq node.exe" 2>nul | find /i "node.exe" >nul
if errorlevel 1 (
    echo ❌ No Node.js processes running
) else (
    echo ✅ Node.js processes found:
    tasklist /fi "imagename eq node.exe"
)

echo.
echo 📋 Step 2: Check port usage
echo ---------------------------
echo Checking port 5000 (backend):
netstat -ano | findstr ":5000"
if errorlevel 1 (
    echo ❌ Port 5000 is free (backend not running)
) else (
    echo ✅ Port 5000 is in use
)

echo.
echo Checking port 5173 (frontend):
netstat -ano | findstr ":5173"
if errorlevel 1 (
    echo ❌ Port 5173 is free (frontend not running)
) else (
    echo ✅ Port 5173 is in use
)

echo.
echo Checking port 5174 (frontend):
netstat -ano | findstr ":5174"
if errorlevel 1 (
    echo ❌ Port 5174 is free (frontend not running)
) else (
    echo ✅ Port 5174 is in use
)

echo.
echo 📋 Step 3: Check environment files
echo ---------------------------------
if exist .env (
    echo ✅ Frontend .env exists
) else (
    echo ❌ Frontend .env missing
)

if exist backend\.env (
    echo ✅ Backend .env exists
) else (
    echo ❌ Backend .env missing
)

echo.
echo 📋 Step 4: Check dependencies
echo -----------------------------
if exist node_modules (
    echo ✅ Frontend node_modules exists
) else (
    echo ❌ Frontend node_modules missing
)

if exist backend\node_modules (
    echo ✅ Backend node_modules exists
) else (
    echo ❌ Backend node_modules missing
)

echo.
echo 📋 Step 5: Test backend startup
echo ------------------------------
echo Attempting to start backend in test mode...
cd backend
start "Backend Test" cmd /k "echo Testing backend startup... && npm run dev"
cd ..
timeout /t 5 /nobreak >nul

echo.
echo 📋 Step 6: Test frontend startup
echo -------------------------------
echo Attempting to start frontend in test mode...
start "Frontend Test" cmd /k "echo Testing frontend startup... && npm run dev"
timeout /t 5 /nobreak >nul

echo.
echo 📋 Step 7: Test connections
echo --------------------------
echo Testing backend health endpoint:
curl -s http://localhost:5000/api/health >nul 2>&1
if errorlevel 1 (
    echo ❌ Backend not responding
) else (
    echo ✅ Backend is responding
)

echo Testing frontend on port 5173:
curl -s http://localhost:5173 >nul 2>&1
if errorlevel 1 (
    echo ❌ Frontend not responding on 5173
) else (
    echo ✅ Frontend is responding on 5173
)

echo Testing frontend on port 5174:
curl -s http://localhost:5174 >nul 2>&1
if errorlevel 1 (
    echo ❌ Frontend not responding on 5174
) else (
    echo ✅ Frontend is responding on 5174
)

echo.
echo ======================================
echo 🎯 DIAGNOSTIC SUMMARY
echo ======================================
echo.
echo 💡 If servers are not starting, check:
echo    1. Are you in the correct directory?
echo    2. Are .env files present?
echo    3. Are dependencies installed?
echo    4. Are there error messages in the console windows?
echo.
echo 🔧 Quick fixes to try:
echo    1. Run: setup-env-improved.bat
echo    2. Run: taskkill /f /im node.exe
echo    3. Run: start.bat
echo.
echo 📍 Manual start commands:
echo    Backend: cd backend && npm run dev
echo    Frontend: npm run dev
echo.
echo 📍 Test URLs:
echo    Backend: http://localhost:5000/api/health
echo    Frontend: http://localhost:5173 or http://localhost:5174
echo ======================================
echo.
pause 
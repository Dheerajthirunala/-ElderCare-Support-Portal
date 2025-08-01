@echo off
setlocal enabledelayedexpansion

echo 🔧 ElderCare Connection Fix Tool
echo ================================
echo.

echo 🚨 This script will fix common connection issues
echo.

echo 📋 Step 1: Kill all Node.js processes
echo ------------------------------------
taskkill /f /im node.exe >nul 2>&1
if errorlevel 1 (
    echo ℹ️ No Node.js processes to kill
) else (
    echo ✅ Killed all Node.js processes
)

echo.
echo 📋 Step 2: Create/Update environment files
echo -----------------------------------------
if not exist .env (
    if exist env.example (
        copy env.example .env >nul 2>&1
        echo ✅ Created frontend .env
    ) else (
        echo ❌ env.example not found
    )
) else (
    echo ✅ Frontend .env exists
)

if not exist backend\.env (
    if exist backend\env.example (
        copy backend\env.example backend\.env >nul 2>&1
        echo ✅ Created backend .env
    ) else (
        echo ❌ backend\env.example not found
    )
) else (
    echo ✅ Backend .env exists
)

echo.
echo 📋 Step 3: Install dependencies
echo ------------------------------
if not exist node_modules (
    echo Installing frontend dependencies...
    npm install
    if errorlevel 1 (
        echo ❌ Frontend dependencies failed
        pause
        exit /b 1
    ) else (
        echo ✅ Frontend dependencies installed
    )
) else (
    echo ✅ Frontend dependencies exist
)

if not exist backend\node_modules (
    echo Installing backend dependencies...
    cd backend
    npm install
    if errorlevel 1 (
        echo ❌ Backend dependencies failed
        pause
        exit /b 1
    ) else (
        echo ✅ Backend dependencies installed
    )
    cd ..
) else (
    echo ✅ Backend dependencies exist
)

echo.
echo 📋 Step 4: Create necessary directories
echo -------------------------------------
if not exist backend\uploads mkdir backend\uploads
if not exist backend\uploads\dev mkdir backend\uploads\dev
if not exist backend\logs mkdir backend\logs
if not exist backend\logs\dev mkdir backend\logs\dev
echo ✅ Created necessary directories

echo.
echo 📋 Step 5: Start backend server
echo ------------------------------
echo Starting backend server...
cd backend
start "Backend Server" cmd /k "npm run dev"
cd ..

echo Waiting for backend to start...
timeout /t 8 /nobreak >nul

echo.
echo 📋 Step 6: Test backend
echo ----------------------
echo Testing backend health endpoint...
curl -s http://localhost:5000/api/health >nul 2>&1
if errorlevel 1 (
    echo ❌ Backend not responding
    echo 💡 Check the backend console window for errors
) else (
    echo ✅ Backend is responding
)

echo.
echo 📋 Step 7: Start frontend server
echo -------------------------------
echo Starting frontend server...
start "Frontend Server" cmd /k "npm run dev"

echo Waiting for frontend to start...
timeout /t 8 /nobreak >nul

echo.
echo 📋 Step 8: Test frontend
echo -----------------------
echo Testing frontend on port 5173...
curl -s http://localhost:5173 >nul 2>&1
if errorlevel 1 (
    echo ❌ Frontend not responding on 5173
) else (
    echo ✅ Frontend is responding on 5173
)

echo Testing frontend on port 5174...
curl -s http://localhost:5174 >nul 2>&1
if errorlevel 1 (
    echo ❌ Frontend not responding on 5174
) else (
    echo ✅ Frontend is responding on 5174
)

echo.
echo ================================
echo 🎯 FIX COMPLETED
echo ================================
echo.
echo 📍 Try accessing:
echo    Frontend: http://localhost:5173 or http://localhost:5174
echo    Backend: http://localhost:5000/api/health
echo.
echo 💡 If still not working:
echo    1. Check the console windows for error messages
echo    2. Make sure you're in the correct directory
echo    3. Try running the diagnostic tool: diagnose-connection.bat
echo.
echo 🔧 Console windows should show:
echo    Backend: "Server running on http://localhost:5000"
echo    Frontend: "VITE v5.x.x ready"
echo ================================
echo.
pause 
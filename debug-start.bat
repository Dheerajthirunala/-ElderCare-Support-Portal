@echo off
setlocal enabledelayedexpansion

echo 🔍 DEBUG: ElderCare Support Portal Startup
echo ==========================================
echo.

echo 📋 Step 1: Checking environment...
if exist .env (
    echo ✅ Frontend .env exists
) else (
    echo ❌ Frontend .env missing - creating...
    if exist env.example (
        copy env.example .env >nul 2>&1
        echo ✅ Created frontend .env
    ) else (
        echo ❌ env.example not found!
    )
)

if exist backend\.env (
    echo ✅ Backend .env exists
) else (
    echo ❌ Backend .env missing - creating...
    if exist backend\env.example (
        copy backend\env.example backend\.env >nul 2>&1
        echo ✅ Created backend .env
    ) else (
        echo ❌ backend\env.example not found!
    )
)

echo.
echo 📋 Step 2: Checking dependencies...
if exist node_modules (
    echo ✅ Frontend dependencies found
) else (
    echo ❌ Frontend dependencies missing - installing...
    npm install
    if errorlevel 1 (
        echo ❌ Failed to install frontend dependencies
        pause
        exit /b 1
    )
)

if exist backend\node_modules (
    echo ✅ Backend dependencies found
) else (
    echo ❌ Backend dependencies missing - installing...
    cd backend
    npm install
    if errorlevel 1 (
        echo ❌ Failed to install backend dependencies
        pause
        exit /b 1
    )
    cd ..
)

echo.
echo 📋 Step 3: Killing existing processes...
taskkill /f /im node.exe >nul 2>&1
echo ✅ Killed existing Node.js processes

echo.
echo 📋 Step 4: Starting backend server...
cd backend
echo 🔍 DEBUG: Current directory: %CD%
echo 🔍 DEBUG: Running: npm run dev
start "Backend Debug" cmd /k "echo Starting backend server... && npm run dev"
cd ..

echo.
echo 📋 Step 5: Waiting for backend to start...
timeout /t 10 /nobreak >nul

echo.
echo 📋 Step 6: Checking if backend is responding...
curl -s http://localhost:5000/api/health >nul 2>&1
if errorlevel 1 (
    echo ❌ Backend not responding on port 5000
    echo 💡 Check the backend console window for errors
) else (
    echo ✅ Backend is responding
)

echo.
echo 📋 Step 7: Starting frontend server...
echo 🔍 DEBUG: Current directory: %CD%
echo 🔍 DEBUG: Running: npm run dev
start "Frontend Debug" cmd /k "echo Starting frontend server... && npm run dev"

echo.
echo 📋 Step 8: Waiting for frontend to start...
timeout /t 10 /nobreak >nul

echo.
echo 📋 Step 9: Checking if frontend is responding...
curl -s http://localhost:5173 >nul 2>&1
if errorlevel 1 (
    echo ❌ Frontend not responding on port 5173
    echo 💡 Check the frontend console window for errors
) else (
    echo ✅ Frontend is responding
)

echo.
echo 📋 Step 10: Opening browser...
start http://127.0.0.1:5173

echo.
echo ==========================================
echo 🎯 DEBUG SUMMARY:
echo.
echo 📍 Backend should be at: http://127.0.0.1:5000
echo 📍 Frontend should be at: http://127.0.0.1:5173
echo 📍 Health check: http://127.0.0.1:5000/api/health
echo.
echo 💡 If servers aren't starting:
echo 💡 1. Check the console windows for error messages
echo 💡 2. Make sure ports 5000 and 5173 are not in use
echo 💡 3. Try running manually: cd backend && npm run dev
echo 💡 4. Try running manually: npm run dev
echo ==========================================
echo.
pause
endlocal 
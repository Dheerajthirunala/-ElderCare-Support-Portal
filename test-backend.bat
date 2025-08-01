@echo off
echo 🔍 Testing Backend Startup
echo ==========================
echo.

echo 📋 Step 1: Kill existing processes
taskkill /f /im node.exe >nul 2>&1
echo ✅ Killed existing processes

echo.
echo 📋 Step 2: Check backend directory
if not exist backend (
    echo ❌ Backend directory not found
    pause
    exit /b 1
)
echo ✅ Backend directory exists

echo.
echo 📋 Step 3: Check backend .env
if not exist backend\.env (
    if exist backend\env.example (
        copy backend\env.example backend\.env >nul 2>&1
        echo ✅ Created backend .env
    ) else (
        echo ❌ backend\env.example not found
        pause
        exit /b 1
    )
) else (
    echo ✅ Backend .env exists
)

echo.
echo 📋 Step 4: Check backend dependencies
if not exist backend\node_modules (
    echo Installing backend dependencies...
    cd backend
    npm install
    if errorlevel 1 (
        echo ❌ Failed to install backend dependencies
        pause
        exit /b 1
    )
    cd ..
) else (
    echo ✅ Backend dependencies exist
)

echo.
echo 📋 Step 5: Test backend startup
echo Starting backend in test mode...
cd backend
start "Backend Test" cmd /k "echo Testing backend startup... && npm run dev"
cd ..

echo Waiting 10 seconds for backend to start...
timeout /t 10 /nobreak >nul

echo.
echo 📋 Step 6: Test backend response
echo Testing backend health endpoint...
curl -s http://localhost:5000/api/health
if errorlevel 1 (
    echo.
    echo ❌ Backend not responding
    echo 💡 Check the backend console window for error messages
    echo 💡 Common issues:
    echo    - Missing dependencies
    echo    - Port already in use
    echo    - Environment file issues
    echo    - MongoDB connection errors (this is OK for demo mode)
) else (
    echo.
    echo ✅ Backend is working!
)

echo.
echo ==========================
echo 🎯 TEST COMPLETED
echo ==========================
echo.
echo 💡 If backend failed:
echo    1. Check the console window for specific error messages
echo    2. Make sure you're in the project root directory
echo    3. Try running: setup-env-improved.bat
echo.
echo 📍 Backend should be available at:
echo    http://localhost:5000/api/health
echo ==========================
echo.
pause 
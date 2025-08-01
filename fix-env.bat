@echo off
echo 🔧 Fixing environment configuration...
echo.

REM Copy backend environment file
if exist backend\env.example (
    copy backend\env.example backend\.env >nul 2>&1
    echo ✅ Created backend .env file
) else (
    echo ❌ backend\env.example not found
)

REM Copy frontend environment file
if exist env.example (
    copy env.example .env >nul 2>&1
    echo ✅ Created frontend .env file
) else (
    echo ❌ env.example not found
)

echo.
echo ✅ Environment files created!
echo 🚀 Starting servers...
echo.

REM Kill any existing Node processes
taskkill /f /im node.exe >nul 2>&1

REM Start backend server
echo 🔄 Starting backend server...
start "Backend Server" cmd /k "cd backend && npm start"

REM Wait a moment for backend to start
timeout /t 3 /nobreak >nul

REM Start frontend server
echo 🔄 Starting frontend server...
start "Frontend Server" cmd /k "npm run dev"

echo.
echo ✅ Servers started!
echo 🌐 Frontend: http://localhost:5173
echo 🔧 Backend: http://localhost:5000
echo.
pause 
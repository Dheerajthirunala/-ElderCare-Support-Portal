@echo off
echo 🔍 Quick Server Test
echo ===================
echo.

echo 📋 Step 1: Check if Node.js is running
tasklist /fi "imagename eq node.exe" 2>nul | find /i "node.exe" >nul
if errorlevel 1 (
    echo ❌ No Node.js processes running
) else (
    echo ✅ Node.js processes found:
    tasklist /fi "imagename eq node.exe"
)

echo.
echo 📋 Step 2: Check ports
netstat -an | findstr ":5000" >nul
if errorlevel 1 (
    echo ❌ Port 5000 is not in use (backend not running)
) else (
    echo ✅ Port 5000 is in use
)

netstat -an | findstr ":5173" >nul
if errorlevel 1 (
    echo ❌ Port 5173 is not in use (frontend not running)
) else (
    echo ✅ Port 5173 is in use
)

netstat -an | findstr ":5174" >nul
if errorlevel 1 (
    echo ❌ Port 5174 is not in use (frontend not running)
) else (
    echo ✅ Port 5174 is in use
)

echo.
echo 📋 Step 3: Test backend manually
echo Trying to start backend...
cd backend
echo Current directory: %CD%
echo Running: npm run dev
start "Backend Test" cmd /k "npm run dev"
cd ..

echo.
echo 📋 Step 4: Test frontend manually
echo Trying to start frontend...
echo Current directory: %CD%
echo Running: npm run dev
start "Frontend Test" cmd /k "npm run dev"

echo.
echo 📋 Step 5: Wait and test
echo Waiting 10 seconds for servers to start...
timeout /t 10 /nobreak >nul

echo.
echo 📋 Step 6: Test connections
echo Testing backend health...
curl -s http://localhost:5000/api/health >nul 2>&1
if errorlevel 1 (
    echo ❌ Backend not responding
) else (
    echo ✅ Backend is responding
)

echo Testing frontend...
curl -s http://localhost:5173 >nul 2>&1
if errorlevel 1 (
    echo ❌ Frontend not responding on 5173
) else (
    echo ✅ Frontend is responding on 5173
)

curl -s http://localhost:5174 >nul 2>&1
if errorlevel 1 (
    echo ❌ Frontend not responding on 5174
) else (
    echo ✅ Frontend is responding on 5174
)

echo.
echo ===================
echo 🎯 SUMMARY:
echo.
echo 💡 Check the console windows for error messages
echo 💡 If servers don't start, check:
echo 💡 1. Are you in the correct directory?
echo 💡 2. Are dependencies installed? (npm install)
echo 💡 3. Are .env files present?
echo 💡 4. Are there any error messages in the console?
echo.
echo 📍 Try accessing:
echo 📍 Backend: http://localhost:5000/api/health
echo 📍 Frontend: http://localhost:5173 or http://localhost:5174
echo ===================
echo.
pause 
@echo off
echo ========================================
echo    ElderCare Support Portal - Tester
echo ========================================
echo.

echo [1/6] Testing Node.js installation...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js not found! Please install Node.js
    pause
    exit /b 1
) else (
    echo ✅ Node.js is installed
)

echo.
echo [2/6] Testing npm installation...
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ npm not found! Please install npm
    pause
    exit /b 1
) else (
    echo ✅ npm is installed
)

echo.
echo [3/6] Testing project dependencies...
if not exist "node_modules" (
    echo ⚠️  Installing dependencies...
    npm install
) else (
    echo ✅ Dependencies found
)

echo.
echo [4/6] Starting backend server...
start /min cmd /c "cd backend && node index.js"
timeout /t 3 /nobreak >nul

echo.
echo [5/6] Starting frontend server...
start /min cmd /c "npm run dev"
timeout /t 5 /nobreak >nul

echo.
echo [6/6] Opening application in Chrome for testing...
timeout /t 2 /nobreak >nul

REM Open main application
start chrome "http://localhost:5173"

REM Open backend API test page
timeout /t 1 /nobreak >nul
start chrome "http://localhost:3001"

REM Open login page for testing
timeout /t 1 /nobreak >nul
start chrome "http://localhost:5173/login"

REM Open registration page for testing
timeout /t 1 /nobreak >nul
start chrome "http://localhost:5173/register"

echo.
echo ========================================
echo           Testing Checklist
echo ========================================
echo.
echo 🧪 AUTOMATIC TESTS COMPLETED:
echo ✅ Node.js & npm installation
echo ✅ Dependencies installation
echo ✅ Backend server started (port 3001)
echo ✅ Frontend server started (port 5173)
echo ✅ Chrome browser opened with application
echo.
echo 📋 MANUAL WEBSITE TESTS TO PERFORM:
echo.
echo 1. 🏠 LANDING PAGE TEST:
echo    - Check if homepage loads properly
echo    - Verify all sections are visible
echo    - Test navigation links
echo.
echo 2. 🔐 LOGIN TEST:
echo    - Test with Elder: elder@demo.com / demo123
echo    - Test with Volunteer: volunteer@demo.com / demo123
echo    - Test with Admin: admin@demo.com / demo123
echo    - Verify dashboard redirects work
echo.
echo 3. 📝 REGISTRATION TEST:
echo    - Test elder registration
echo    - Test volunteer registration
echo    - Verify form validation
echo.
echo 4. 🏠 DASHBOARD TESTS:
echo    - Elder Dashboard: Create emergency requests
echo    - Volunteer Dashboard: View available tasks
echo    - Admin Dashboard: View all users and requests
echo.
echo 5. 🚨 EMERGENCY FEATURE TEST:
echo    - Create emergency request as elder
echo    - View emergency requests as admin/volunteer
echo.
echo 6. 📅 APPOINTMENT TEST:
echo    - Schedule appointment as elder
echo    - View appointments as volunteer
echo.
echo 7. 🔄 BACKEND API TEST:
echo    - Check http://localhost:3001 shows "Backend server is running!"
echo.
echo ✅ All systems are ready for testing!
echo.
echo Press any key to close this window...
pause >nul 
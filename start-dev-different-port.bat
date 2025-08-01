@echo off
echo 🚀 Starting Vite Dev Server on Different Port
echo ============================================
echo.

echo 📋 Available ports to try:
echo    5173 - Default Vite port
echo    3000 - Common React port
echo    8080 - Alternative port
echo    4000 - Another alternative
echo.

echo 🔧 Trying port 5173...
npx vite --port 5173

if %errorlevel% neq 0 (
    echo.
    echo ❌ Port 5173 is also in use, trying 3000...
    npx vite --port 3000
)

if %errorlevel% neq 0 (
    echo.
    echo ❌ Port 3000 is also in use, trying 8080...
    npx vite --port 8080
)

if %errorlevel% neq 0 (
    echo.
    echo ❌ Port 8080 is also in use, trying 4000...
    npx vite --port 4000
)

echo.
echo 💡 If all ports are busy, run kill-port.bat first
echo.
pause 
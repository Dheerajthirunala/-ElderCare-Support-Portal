@echo off
echo 🔍 Diagnosing 502 Bad Gateway Error
echo ==================================================
echo.

echo 📊 System Information:
echo ----------------------
echo Node.js version:
node --version 2>nul || echo ❌ Node.js not installed
echo.
echo npm version:
npm --version 2>nul || echo ❌ npm not installed
echo.

echo 📊 Process Information:
echo ----------------------
echo Checking for Node.js processes:
tasklist /fi "imagename eq node.exe" 2>nul | find "node.exe" >nul
if %errorlevel% equ 0 (
    echo ⚠️  Found Node.js processes running
    tasklist /fi "imagename eq node.exe"
) else (
    echo ✅ No Node.js processes running
)
echo.

echo 📊 Port Information:
echo -------------------
echo Checking ports 5000, 5173, 5174:
netstat -ano | findstr ":5000\|:5173\|:5174" || echo ✅ Ports are free
echo.

echo 📊 File System Information:
echo ---------------------------
echo Checking for environment files:
if exist backend\.env (
    echo ✅ Backend .env exists
) else (
    echo ❌ Backend .env missing
)

if exist .env (
    echo ✅ Frontend .env exists
) else (
    echo ❌ Frontend .env missing
)

echo.
echo Checking for node_modules:
if exist backend\node_modules (
    echo ✅ Backend node_modules exist
) else (
    echo ❌ Backend node_modules missing
)

if exist node_modules (
    echo ✅ Frontend node_modules exist
) else (
    echo ❌ Frontend node_modules missing
)

echo.
echo 📊 Package.json Information:
echo ----------------------------
if exist backend\package.json (
    echo ✅ Backend package.json exists
) else (
    echo ❌ Backend package.json missing
)

if exist package.json (
    echo ✅ Frontend package.json exists
) else (
    echo ❌ Frontend package.json missing
)

echo.
echo ==================================================
echo 💡 Recommendations:
echo ==================================================
echo.
echo If you see missing files:
echo 1. Run fix-502.bat to fix everything
echo.
echo If Node.js is not installed:
echo 1. Download from https://nodejs.org/
echo 2. Install and restart computer
echo 3. Run fix-502.bat
echo.
echo If ports are in use:
echo 1. Close other applications using ports 5000, 5173, 5174
echo 2. Run fix-502.bat
echo.
echo ==================================================
echo.
pause 
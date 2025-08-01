@echo off
echo 🔍 Testing Authentication Flow
echo =============================
echo.

echo 📋 Step 1: Clearing localStorage to test fresh start...
echo localStorage.clear() > clear-storage.js
node clear-storage.js 2>nul

echo.
echo 📋 Step 2: Checking if localStorage is cleared...
if exist "clear-storage.js" del clear-storage.js

echo.
echo 📋 Step 3: Starting development server...
echo.
echo 💡 The app should now:
echo    1. Start with a default elder user
echo    2. Automatically redirect to elder dashboard
echo    3. Show the RoleTest component in top-right
echo.
echo 🚀 Starting server...
npm run dev:3000

echo.
echo 💡 If you see the login page instead:
echo    1. Check the browser console for errors
echo    2. Verify AuthContext is working properly
echo    3. Try refreshing the page
echo.
pause 
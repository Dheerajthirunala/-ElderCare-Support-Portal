@echo off
echo 🔧 Fixing Database Issues
echo ========================
echo.

echo 📋 Step 1: Testing MongoDB Atlas connection...
cd backend
node test-db.js

if %errorlevel% neq 0 (
    echo ❌ Database connection failed
    echo.
    echo 💡 Checking environment variables...
    if exist "env.development" (
        echo ✅ env.development exists
        findstr "MONGODB_URI" env.development
    ) else (
        echo ❌ env.development missing
    )
    echo.
    pause
    exit /b 1
)

echo.
echo ✅ Database connection successful
echo.

echo 📋 Step 2: Testing user update operations...
node test-user-updates.js

if %errorlevel% neq 0 (
    echo ❌ User update tests failed
    echo.
    echo 💡 This might indicate:
    echo    - Database permissions issue
    echo    - Network connectivity problem
    echo    - MongoDB Atlas configuration issue
    echo.
    pause
    exit /b 1
)

echo.
echo ✅ User update tests successful
echo.

echo 📋 Step 3: Installing/updating dependencies...
npm install

echo.
echo 📋 Step 4: Starting backend server...
echo.
echo 💡 The backend should now be running on port 5000
echo 💡 You can test the API endpoints:
echo    - POST http://localhost:5000/api/users/register
echo    - POST http://localhost:5000/api/users/login
echo    - PUT http://localhost:5000/api/users/profile
echo.
echo 🚀 Starting server...
npm start

echo.
echo 💡 If you encounter issues:
echo    1. Check MongoDB Atlas network access
echo    2. Verify database user credentials
echo    3. Ensure IP is whitelisted in Atlas
echo    4. Check environment variables
echo.
pause 
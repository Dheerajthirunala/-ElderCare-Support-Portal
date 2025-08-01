@echo off
echo ========================================
echo ElderCare Portal - MongoDB Atlas Setup
echo ========================================
echo.

echo This script will help you configure MongoDB Atlas connection.
echo.

echo Please provide your MongoDB Atlas connection details:
echo.

set /p ATLAS_USERNAME="Enter your MongoDB Atlas username: "
set /p ATLAS_PASSWORD="Enter your MongoDB Atlas password: "
set /p ATLAS_CLUSTER="Enter your cluster name (e.g., cluster0): "
set /p ATLAS_DATABASE="Enter your database name (default: eldercare): "

if "%ATLAS_DATABASE%"=="" set ATLAS_DATABASE=eldercare

echo.
echo Generating MongoDB Atlas connection string...

set MONGODB_URI=mongodb+srv://%ATLAS_USERNAME%:%ATLAS_PASSWORD%@%ATLAS_CLUSTER%.mongodb.net/%ATLAS_DATABASE%?retryWrites=true^&w=majority

echo.
echo Your MongoDB Atlas URI will be:
echo %MONGODB_URI%
echo.

echo Updating backend environment file...

cd backend

rem Create a new .env file with MongoDB Atlas configuration
(
echo # ========================================
echo # ElderCare Support Portal - Backend Environment
echo # ========================================
echo.
echo # ========================================
echo # DATABASE CONFIGURATION - MongoDB Atlas
echo # ========================================
echo MONGODB_URI=%MONGODB_URI%
echo MONGO_OPTIONS_MAX_POOL_SIZE=10
echo MONGO_OPTIONS_SERVER_SELECTION_TIMEOUT_MS=5000
echo MONGO_OPTIONS_SOCKET_TIMEOUT_MS=45000
echo.
echo # ========================================
echo # SERVER CONFIGURATION
echo # ========================================
echo PORT=5000
echo HOST=127.0.0.1
echo NODE_ENV=development
echo API_VERSION=v1
echo API_PREFIX=/api
echo.
echo # ========================================
echo # SECURITY CONFIGURATION
echo # ========================================
echo JWT_SECRET=eldercare-jwt-secret-key-2024-secure
echo JWT_EXPIRE=30d
echo JWT_REFRESH_SECRET=eldercare-refresh-secret-key-2024
echo JWT_REFRESH_EXPIRE=7d
echo BCRYPT_ROUNDS=12
echo.
echo # ========================================
echo # CORS CONFIGURATION
echo # ========================================
echo CORS_ORIGIN=http://localhost:3000,http://localhost:5173,http://localhost:5174,http://127.0.0.1:5173,http://127.0.0.1:5174
echo.
echo # ========================================
echo # LOGGING CONFIGURATION
echo # ========================================
echo LOG_LEVEL=info
echo LOG_FILE=logs/app.log
echo.
echo # ========================================
echo # RATE LIMITING
echo # ========================================
echo RATE_LIMIT_WINDOW_MS=900000
echo RATE_LIMIT_MAX_REQUESTS=100
echo.
echo # ========================================
echo # FILE UPLOAD CONFIGURATION
echo # ========================================
echo MAX_FILE_SIZE=5242880
echo UPLOAD_PATH=uploads/
) > .env

echo.
echo ✅ Environment file updated successfully!
echo.
echo Now installing backend dependencies...
call npm install

echo.
echo Testing MongoDB connection...
node -e "
require('dotenv').config();
const mongoose = require('mongoose');
console.log('Testing connection to:', process.env.MONGODB_URI.replace(/\/\/[^:]+:[^@]+@/, '//***:***@'));
mongoose.connect(process.env.MONGODB_URI)
  .then(() => {
    console.log('✅ MongoDB Atlas connection successful!');
    process.exit(0);
  })
  .catch(err => {
    console.error('❌ MongoDB Atlas connection failed:', err.message);
    process.exit(1);
  });
"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✅ MongoDB Atlas setup completed successfully!
    echo.
    echo Next steps:
    echo 1. Start the backend server: npm start
    echo 2. The frontend will automatically connect to the backend
    echo 3. Data will now be saved to MongoDB Atlas
) else (
    echo.
    echo ❌ MongoDB Atlas connection failed. Please check:
    echo 1. Your username and password are correct
    echo 2. Your cluster name is correct
    echo 3. Your IP address is whitelisted in MongoDB Atlas
    echo 4. Your database user has read/write permissions
)

echo.
pause

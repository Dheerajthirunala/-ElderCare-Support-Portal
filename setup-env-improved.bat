@echo off
setlocal enabledelayedexpansion

echo 🚀 CareConnect Platform - Environment Setup
echo ==================================================
echo.

echo 📁 Setting up environment files...
echo.

REM Create frontend .env file
if not exist .env (
    if exist env.example (
        copy env.example .env >nul 2>&1
        echo ✅ Created frontend .env file
    ) else (
        echo ❌ env.example not found
        echo 📝 Creating basic frontend .env file...
        (
            echo VITE_API_URL=http://localhost:5000
            echo VITE_APP_NAME=CareConnect
            echo VITE_APP_VERSION=1.0.0
            echo VITE_DEMO_MODE=true
        ) > .env
        echo ✅ Created basic frontend .env file
    )
) else (
    echo ✅ Frontend .env already exists
)

REM Create backend .env file
if not exist backend\.env (
    if exist backend\env.example (
        copy backend\env.example backend\.env >nul 2>&1
        echo ✅ Created backend .env file
    ) else (
        echo ❌ backend\env.example not found
        echo 📝 Creating basic backend .env file...
        (
            echo PORT=5000
            echo NODE_ENV=development
            echo MONGO_URI=mongodb://localhost:27017/careconnect
            echo JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
            echo JWT_EXPIRES_IN=7d
            echo CORS_ORIGIN=http://localhost:5173
            echo RATE_LIMIT_WINDOW_MS=900000
            echo RATE_LIMIT_MAX_REQUESTS=100
        ) > backend\.env
        echo ✅ Created basic backend .env file
    )
) else (
    echo ✅ Backend .env already exists
)

REM Create development backend .env file
if not exist backend\.env.development (
    if exist backend\env.development (
        copy backend\env.development backend\.env.development >nul 2>&1
        echo ✅ Created development backend .env file
    ) else (
        echo ❌ backend\env.development not found
        echo 📝 Creating development backend .env file...
        (
            echo PORT=5000
            echo NODE_ENV=development
            echo MONGO_URI=mongodb://localhost:27017/careconnect-dev
            echo JWT_SECRET=dev-secret-key-change-in-production
            echo JWT_EXPIRES_IN=7d
            echo CORS_ORIGIN=http://localhost:5173
            echo RATE_LIMIT_WINDOW_MS=900000
            echo RATE_LIMIT_MAX_REQUESTS=100
            echo ENABLE_MOCK_DATA=true
            echo ENABLE_DATABASE_SEEDING=true
            echo LOG_LEVEL=debug
        ) > backend\.env.development
        echo ✅ Created development backend .env file
    )
) else (
    echo ✅ Development backend .env already exists
)

echo.
echo 📁 Creating necessary directories...
if not exist backend\uploads mkdir backend\uploads
if not exist backend\uploads\dev mkdir backend\uploads\dev
if not exist backend\logs mkdir backend\logs
if not exist backend\logs\dev mkdir backend\logs\dev
echo ✅ Created necessary directories

echo.
echo 🔍 Checking Node.js installation...
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js is not installed or not in PATH
    echo 💡 Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
) else (
    for /f "tokens=*" %%i in ('node --version') do set NODE_VERSION=%%i
    echo ✅ Node.js found: !NODE_VERSION!
)

echo.
echo 🔍 Checking npm installation...
npm --version >nul 2>&1
if errorlevel 1 (
    echo ❌ npm is not installed or not in PATH
    pause
    exit /b 1
) else (
    for /f "tokens=*" %%i in ('npm --version') do set NPM_VERSION=%%i
    echo ✅ npm found: !NPM_VERSION!
)

echo.
echo 📦 Installing frontend dependencies...
if not exist node_modules (
    echo 🔄 Installing frontend packages...
    npm install
    if errorlevel 1 (
        echo ❌ Failed to install frontend dependencies
        echo 💡 Try running: npm install --force
        pause
        exit /b 1
    ) else (
        echo ✅ Frontend dependencies installed
    )
) else (
    echo ✅ Frontend dependencies already installed
)

echo.
echo 📦 Installing backend dependencies...
if not exist backend\node_modules (
    echo 🔄 Installing backend packages...
    cd backend
    npm install
    if errorlevel 1 (
        echo ❌ Failed to install backend dependencies
        echo 💡 Try running: npm install --force
        cd ..
        pause
        exit /b 1
    ) else (
        echo ✅ Backend dependencies installed
    )
    cd ..
) else (
    echo ✅ Backend dependencies already installed
)

echo.
echo 🔧 Validating environment configuration...
echo.

REM Check if .env files exist and have content
if exist .env (
    echo ✅ Frontend .env file exists
) else (
    echo ❌ Frontend .env file missing
)

if exist backend\.env (
    echo ✅ Backend .env file exists
) else (
    echo ❌ Backend .env file missing
)

if exist backend\.env.development (
    echo ✅ Development .env file exists
) else (
    echo ❌ Development .env file missing
)

echo.
echo ==================================================
echo 📋 Configuration Summary
echo ==================================================
echo.
echo 📍 Frontend URL: http://localhost:5173
echo 📍 Backend URL: http://localhost:5000
echo 📍 Health Check: http://localhost:5000/api/health
echo.
echo 🚀 You can now start the application using:
echo    • start-simple.bat (Quick start)
echo    • npm run dev (Frontend only)
echo    • cd backend ^&^& npm start (Backend only)
echo.
echo 💡 Environment Features:
echo    • Development-optimized settings
echo    • CORS configured for multiple ports
echo    • Rate limiting and security settings
echo    • Mock data enabled for demo mode
echo.
echo 🔧 Customization:
echo    • Edit .env files to customize settings
echo    • Use backend/.env.development for dev-specific settings
echo.
echo ✅ Environment setup completed!
echo ==================================================
echo.
pause 
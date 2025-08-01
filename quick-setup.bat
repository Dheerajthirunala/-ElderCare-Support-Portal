@echo off
echo 🚀 CareConnect - Quick Environment Setup
echo ========================================
echo.

echo 📁 Creating environment files...

REM Create frontend .env
echo VITE_API_URL=http://localhost:5000> .env
echo VITE_APP_NAME=CareConnect>> .env
echo VITE_APP_VERSION=1.0.0>> .env
echo VITE_DEMO_MODE=true>> .env
echo ✅ Created frontend .env

REM Create backend .env
echo PORT=5000> backend\.env
echo NODE_ENV=development>> backend\.env
echo MONGO_URI=mongodb://localhost:27017/careconnect>> backend\.env
echo JWT_SECRET=dev-secret-key-change-in-production>> backend\.env
echo JWT_EXPIRES_IN=7d>> backend\.env
echo CORS_ORIGIN=http://localhost:5173>> backend\.env
echo RATE_LIMIT_WINDOW_MS=900000>> backend\.env
echo RATE_LIMIT_MAX_REQUESTS=100>> backend\.env
echo ENABLE_MOCK_DATA=true>> backend\.env
echo ENABLE_DATABASE_SEEDING=true>> backend\.env
echo LOG_LEVEL=debug>> backend\.env
echo ✅ Created backend .env

echo.
echo 📦 Installing dependencies...

REM Install frontend dependencies
echo 🔄 Installing frontend packages...
npm install
if errorlevel 1 (
    echo ❌ Frontend installation failed
    pause
    exit /b 1
)
echo ✅ Frontend dependencies installed

REM Install backend dependencies
echo 🔄 Installing backend packages...
cd backend
npm install
if errorlevel 1 (
    echo ❌ Backend installation failed
    cd ..
    pause
    exit /b 1
)
cd ..
echo ✅ Backend dependencies installed

echo.
echo 📁 Creating directories...
if not exist backend\uploads mkdir backend\uploads
if not exist backend\logs mkdir backend\logs
echo ✅ Created directories

echo.
echo ========================================
echo ✅ Environment setup completed!
echo ========================================
echo.
echo 🚀 To start the application:
echo    • Run: start-simple.bat
echo    • Or manually: npm run dev (frontend) + cd backend ^&^& npm start
echo.
echo 💡 Demo Users:
echo    • Elder: elder@demo.com / demo123
echo    • Volunteer: volunteer@demo.com / demo123
echo    • Admin: admin@demo.com / demo123
echo.
pause 
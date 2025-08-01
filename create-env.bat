@echo off
echo 🔧 Creating environment files...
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
echo 🚀 You can now start the application
echo.
pause 
@echo off
echo 🚀 Preparing ElderCare Support Portal for Render Deployment...
echo.

echo ✅ Step 1: Checking project structure...
if exist "backend\package.json" (
    echo    ✓ Backend package.json found
) else (
    echo    ❌ Backend package.json not found
    exit /b 1
)

if exist "package.json" (
    echo    ✓ Frontend package.json found
) else (
    echo    ❌ Frontend package.json not found
    exit /b 1
)

if exist "render.yaml" (
    echo    ✓ Render configuration found
) else (
    echo    ❌ Render configuration not found
    exit /b 1
)

echo.
echo ✅ Step 2: Testing frontend build...
call npm run build
if %ERRORLEVEL% neq 0 (
    echo    ❌ Frontend build failed
    exit /b 1
)
echo    ✓ Frontend build successful

echo.
echo ✅ Step 3: Testing backend dependencies...
cd backend
call npm install
if %ERRORLEVEL% neq 0 (
    echo    ❌ Backend dependency installation failed
    cd ..
    exit /b 1
)
echo    ✓ Backend dependencies installed
cd ..

echo.
echo ✅ Step 4: Checking environment files...
if exist "backend\.env.production" (
    echo    ✓ Production environment file found
) else (
    echo    ⚠️  Production environment file not found (will use Render environment variables)
)

echo.
echo 🎉 Deployment preparation complete!
echo.
echo 📋 Next steps:
echo    1. Commit all changes to Git
echo    2. Push to GitHub
echo    3. Connect repository to Render
echo    4. Deploy using render.yaml or manual configuration
echo.
echo 📖 See RENDER_DEPLOYMENT.md for detailed instructions
echo.
pause

@echo off
echo 🔧 Fixing Import Issues
echo =======================
echo.

echo 📦 Step 1: Installing missing dependencies...
npm install react-hot-toast react-error-boundary react-helmet-async lucide-react

echo.
echo 🔧 Step 2: Verifying component files exist...
if exist "src\components\ToastContainer.tsx" (
    echo ✅ ToastContainer.tsx exists
) else (
    echo ❌ ToastContainer.tsx missing
)

if exist "src\components\SessionTimeoutModal.tsx" (
    echo ✅ SessionTimeoutModal.tsx exists
) else (
    echo ❌ SessionTimeoutModal.tsx missing
)

if exist "src\components\Chatbot.tsx" (
    echo ✅ Chatbot.tsx exists
) else (
    echo ❌ Chatbot.tsx missing
)

if exist "src\components\ErrorBoundary.tsx" (
    echo ✅ ErrorBoundary.tsx exists
) else (
    echo ❌ ErrorBoundary.tsx missing
)

echo.
echo 🔧 Step 3: Checking context files...
if exist "src\contexts\SessionContext.tsx" (
    echo ✅ SessionContext.tsx exists
) else (
    echo ❌ SessionContext.tsx missing
)

if exist "src\contexts\AuthContext.tsx" (
    echo ✅ AuthContext.tsx exists
) else (
    echo ❌ AuthContext.tsx missing
)

echo.
echo 🔧 Step 4: Testing TypeScript compilation...
npx tsc --noEmit --skipLibCheck

if %errorlevel% equ 0 (
    echo ✅ TypeScript compilation successful
) else (
    echo ❌ TypeScript compilation failed
    echo 💡 Check the errors above and fix them
)

echo.
echo =======================
echo Fix Complete!
echo =======================
echo.
echo 🚀 You can now try starting the application:
echo    npm run dev
echo.
pause 
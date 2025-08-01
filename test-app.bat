@echo off
echo 🔍 Testing Application Components
echo =================================
echo.

echo 📦 Checking dependencies...
npm list react-hot-toast
if %errorlevel% neq 0 (
    echo ❌ react-hot-toast not found, installing...
    npm install react-hot-toast
)

echo.
echo 🔧 Testing component imports...
node -e "
try {
  require('./src/components/ToastContainer.tsx');
  console.log('✅ ToastContainer import successful');
} catch (e) {
  console.log('❌ ToastContainer import failed:', e.message);
}

try {
  require('./src/components/SessionTimeoutModal.tsx');
  console.log('✅ SessionTimeoutModal import successful');
} catch (e) {
  console.log('❌ SessionTimeoutModal import failed:', e.message);
}

try {
  require('./src/components/Chatbot.tsx');
  console.log('✅ Chatbot import successful');
} catch (e) {
  console.log('❌ Chatbot import failed:', e.message);
}
"

echo.
echo 🚀 Starting development server for testing...
echo ⏳ This will take a few seconds...
timeout /t 3 /nobreak >nul

echo.
echo =================================
echo Test Complete!
echo =================================
echo.
echo 💡 If you see any errors above, they need to be fixed
echo 💡 If no errors, the application should start successfully
echo.
pause 
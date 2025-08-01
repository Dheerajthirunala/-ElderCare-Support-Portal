@echo off
echo 🌐 Opening CareConnect in Chrome...
echo.

REM Wait a moment for servers to start
timeout /t 5 /nobreak >nul

REM Try to open Chrome with the application
start chrome "http://localhost:5173"

echo ✅ Chrome should open with the application
echo.
echo 💡 If Chrome doesn't open:
echo    • Open Chrome manually
echo    • Go to: http://localhost:5173
echo.
pause 
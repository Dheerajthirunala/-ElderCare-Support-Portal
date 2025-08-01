@echo off
echo Creating .env files for ElderCare Support...

echo.
echo Creating backend .env file...
if not exist "backend\.env" (
    copy "backend\env.example" "backend\.env"
    echo Backend .env file created successfully!
) else (
    echo Backend .env file already exists.
)

echo.
echo Creating frontend .env file...
if not exist ".env" (
    copy "env.example" ".env"
    echo Frontend .env file created successfully!
) else (
    echo Frontend .env file already exists.
)

echo.
echo Environment files setup complete!
echo.
echo Please review and modify the .env files if needed:
echo - backend\.env - Backend configuration
echo - .env - Frontend configuration
echo.
pause 
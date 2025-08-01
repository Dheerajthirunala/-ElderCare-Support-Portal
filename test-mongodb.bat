@echo off
echo 🔍 Testing MongoDB Atlas Connection
echo ====================================
echo.

cd backend
echo 📡 Testing connection to MongoDB Atlas...
node test-db.js

echo.
echo ====================================
echo Test Complete!
echo ====================================
pause 
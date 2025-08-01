# 🔧 ElderCare Support Portal - Troubleshooting Guide

## 🚨 "Connection Refused" Error Solutions

### Quick Fix Steps

1. **Run the diagnostic tool:**
   ```bash
   diagnose-connection.bat
   ```

2. **Run the fix tool:**
   ```bash
   fix-connection.bat
   ```

3. **Test backend specifically:**
   ```bash
   test-backend.bat
   ```

### Manual Step-by-Step Fix

#### Step 1: Kill All Processes
```bash
taskkill /f /im node.exe
```

#### Step 2: Check Your Directory
Make sure you're in the project root directory:
```bash
dir
# Should show: package.json, backend folder, src folder, etc.
```

#### Step 3: Setup Environment
```bash
setup-env-improved.bat
```

#### Step 4: Start Backend First
```bash
cd backend
npm run dev
```

**Expected Output:**
```
🚀 Server running on http://localhost:5000
📊 Health check: http://localhost:5000/api/health
🌍 Environment: development
🔗 CORS Origins: http://localhost:5173, http://localhost:5174, http://127.0.0.1:5173, http://127.0.0.1:5174
```

#### Step 5: Test Backend
Open a new browser tab and go to:
```
http://localhost:5000/api/health
```

You should see JSON like:
```json
{
  "status": "OK",
  "timestamp": "2024-01-01T12:00:00.000Z",
  "uptime": 123.456,
  "database": "disconnected",
  "environment": "development",
  "version": "1.0.0"
}
```

#### Step 6: Start Frontend (New Terminal)
Open a **new** Command Prompt window:
```bash
cd "C:\Users\asus\OneDrive\Desktop\intership-project\project 1"
npm run dev
```

**Expected Output:**
```
VITE v5.4.19 ready in 1658 ms
➜ Local: http://127.0.0.1:5174/
```

#### Step 7: Test Frontend
Open a new browser tab and go to:
```
http://localhost:5174
```

## 🔍 Common Issues and Solutions

### Issue 1: "Cannot find module"
**Solution:**
```bash
# Frontend
npm install

# Backend
cd backend
npm install
cd ..
```

### Issue 2: "Port already in use"
**Solution:**
```bash
# Kill all Node.js processes
taskkill /f /im node.exe

# Check what's using the port
netstat -ano | findstr ":5000"
netstat -ano | findstr ":5173"
netstat -ano | findstr ":5174"
```

### Issue 3: "MongoDB connection failed"
**This is OK!** The app will work in demo mode without MongoDB.

### Issue 4: "CORS error"
**Solution:** The backend is configured to allow multiple origins. If you still get CORS errors, check that the frontend is running on one of the allowed ports (5173 or 5174).

### Issue 5: "Environment variables not found"
**Solution:**
```bash
# Create .env files
copy env.example .env
copy backend\env.example backend\.env
```

## 🛠️ Advanced Troubleshooting

### Check if servers are actually running:
```bash
# Check Node.js processes
tasklist /fi "imagename eq node.exe"

# Check port usage
netstat -ano | findstr ":5000"
netstat -ano | findstr ":5173"
netstat -ano | findstr ":5174"
```

### Test connections manually:
```bash
# Test backend
curl http://localhost:5000/api/health

# Test frontend
curl http://localhost:5173
curl http://localhost:5174
```

### Check for specific errors:
1. **Backend console window** - Look for red error messages
2. **Frontend console window** - Look for build errors
3. **Browser console** - Press F12 and check for network errors

### Common Error Messages:

#### "Error: listen EADDRINUSE"
- Port is already in use
- Solution: `taskkill /f /im node.exe`

#### "Cannot find module 'express'"
- Dependencies not installed
- Solution: `npm install` in backend directory

#### "Error: ENOENT: no such file or directory"
- Missing files or wrong directory
- Solution: Make sure you're in the project root

#### "MongoDB connection failed"
- This is expected if MongoDB isn't installed
- The app will work in demo mode

## 🚀 Quick Start Commands

### Option 1: Use the automated scripts
```bash
# Setup everything
setup-env-improved.bat

# Start the application
start.bat
```

### Option 2: Manual start
```bash
# Terminal 1 - Backend
cd backend
npm run dev

# Terminal 2 - Frontend
npm run dev
```

### Option 3: Test individual components
```bash
# Test backend only
test-backend.bat

# Test everything
diagnose-connection.bat
```

## 📋 Success Indicators

✅ **Backend is working when you see:**
- "Server running on http://localhost:5000"
- `http://localhost:5000/api/health` returns JSON

✅ **Frontend is working when you see:**
- "VITE v5.x.x ready"
- `http://localhost:5174` shows the app

✅ **Both working when:**
- You can access the app in your browser
- No "Connection Refused" errors
- Console windows show no red error messages

## 🆘 Still Having Issues?

1. **Run the diagnostic tool** and share the output
2. **Check the console windows** for specific error messages
3. **Make sure you're in the correct directory**
4. **Try the manual steps** above
5. **Check if your antivirus/firewall** is blocking localhost connections

## 📞 Emergency Commands

If nothing else works, try these in order:

```bash
# 1. Nuclear option - kill everything and start fresh
taskkill /f /im node.exe
rmdir /s node_modules
rmdir /s backend\node_modules
setup-env-improved.bat
start.bat

# 2. Manual fresh start
taskkill /f /im node.exe
npm install
cd backend && npm install && cd ..
start.bat

# 3. Test individual components
test-backend.bat
# Then manually start frontend: npm run dev
``` 
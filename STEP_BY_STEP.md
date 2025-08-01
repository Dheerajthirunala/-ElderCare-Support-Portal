# Step-by-Step Server Start Guide

## 🚨 If you're getting "Connection Refused" errors, follow these steps:

### Step 1: Kill Everything
```bash
# Open Command Prompt as Administrator
# Kill all Node.js processes
taskkill /f /im node.exe
```

### Step 2: Check Your Directory
```bash
# Make sure you're in the project root directory
# You should see these files:
dir
# Should show: package.json, backend folder, src folder, etc.
```

### Step 3: Check Dependencies
```bash
# Check if node_modules exists
dir node_modules
dir backend\node_modules

# If they don't exist, install them:
npm install
cd backend
npm install
cd ..
```

### Step 4: Check Environment Files
```bash
# Check if .env files exist
dir .env
dir backend\.env

# If they don't exist, create them:
copy env.example .env
copy backend\env.example backend\.env
```

### Step 5: Start Backend First
```bash
# Navigate to backend directory
cd backend

# Start the backend server
npm run dev
```

**Expected Output:**
```
🚀 Server running on http://localhost:5000
📊 Health check: http://localhost:5000/api/health
🌍 Environment: development
🔗 CORS Origins: http://localhost:5173, http://localhost:5174, http://127.0.0.1:5173, http://127.0.0.1:5174
```

**If you see errors:**
- **"Cannot find module"** → Run `npm install` in backend directory
- **"Port already in use"** → Run `netstat -ano | findstr ":5000"` to see what's using it
- **"MongoDB connection failed"** → This is OK, the app will work in demo mode

### Step 6: Test Backend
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

### Step 7: Start Frontend (New Terminal)
Open a **new** Command Prompt window and run:
```bash
# Navigate to project root
cd "C:\Users\asus\OneDrive\Desktop\intership-project\project 1"

# Start frontend
npm run dev
```

**Expected Output:**
```
VITE v5.4.19 ready in 1658 ms
➜ Local: http://127.0.0.1:5174/
```

### Step 8: Test Frontend
Open a new browser tab and go to:
```
http://localhost:5174
```

You should see the ElderCare Support Portal homepage.

## 🔧 Troubleshooting

### If Backend Won't Start:

1. **Check for errors in the console**
   - Look for red error messages
   - Common errors: missing modules, port in use, MongoDB issues

2. **Check if port 5000 is free:**
   ```bash
   netstat -ano | findstr ":5000"
   ```

3. **Kill process using port 5000:**
   ```bash
   # Find the PID (last number in the netstat output)
   taskkill /f /pid [PID_NUMBER]
   ```

4. **Reinstall backend dependencies:**
   ```bash
   cd backend
   rmdir /s node_modules
   npm install
   npm run dev
   ```

### If Frontend Won't Start:

1. **Check for errors in the console**
   - Look for red error messages
   - Common errors: missing modules, port in use

2. **Check if port 5173/5174 is free:**
   ```bash
   netstat -ano | findstr ":5173"
   netstat -ano | findstr ":5174"
   ```

3. **Reinstall frontend dependencies:**
   ```bash
   rmdir /s node_modules
   npm install
   npm run dev
   ```

### If Both Servers Start But You Still Get "Connection Refused":

1. **Check Windows Firewall:**
   - Windows Defender might be blocking the connections
   - Try temporarily disabling firewall for testing

2. **Check antivirus software:**
   - Some antivirus software blocks localhost connections
   - Add exceptions for localhost:5000 and localhost:5174

3. **Try different ports:**
   ```bash
   # In backend/.env, change PORT=5000 to PORT=3000
   # In frontend .env, change VITE_API_URL to http://localhost:3000/api
   ```

## 🚀 Quick Commands

### Kill Everything and Start Fresh:
```bash
taskkill /f /im node.exe
cd backend && npm run dev
# In new terminal:
npm run dev
```

### Test if servers are running:
```bash
# Test backend
curl http://localhost:5000/api/health

# Test frontend
curl http://localhost:5174
```

### Check what's using ports:
```bash
netstat -ano | findstr ":5000"
netstat -ano | findstr ":5174"
```

## ✅ Success Indicators

- **Backend**: You see "Server running on http://localhost:5000"
- **Frontend**: You see "VITE v5.4.19 ready"
- **Health Check**: `http://localhost:5000/api/health` returns JSON
- **Frontend**: `http://localhost:5174` shows the app

If you're still having issues, run the quick test:
```bash
quick-test.bat
``` 
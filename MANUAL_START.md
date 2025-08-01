# Manual Start Guide - ElderCare Support Portal

If the automatic start scripts aren't working, follow these steps manually:

## Step 1: Kill Existing Processes
```bash
# Kill any existing Node.js processes
taskkill /f /im node.exe
```

## Step 2: Start Backend Server
```bash
# Navigate to backend directory
cd backend

# Install dependencies (if needed)
npm install

# Start the backend server
npm run dev
```

**Expected Output:**
```
🚀 Server running on http://localhost:5000
📊 Health check: http://localhost:5000/api/health
🌍 Environment: development
🔗 CORS Origin: http://localhost:5173
```

## Step 3: Start Frontend Server (New Terminal)
```bash
# Navigate back to root directory
cd ..

# Install dependencies (if needed)
npm install

# Start the frontend server
npm run dev
```

**Expected Output:**
```
VITE v5.4.19 ready in 1658 ms
➜ Local: http://127.0.0.1:5173/
```

## Step 4: Test the Servers

### Test Backend:
Open your browser and go to: `http://localhost:5000/api/health`

**Expected Response:**
```json
{
  "status": "OK",
  "timestamp": "2024-01-01T12:00:00.000Z",
  "uptime": 123.456,
  "database": "connected",
  "environment": "development",
  "version": "1.0.0"
}
```

### Test Frontend:
Open your browser and go to: `http://localhost:5173`

**Expected:** The ElderCare Support Portal homepage

## Troubleshooting

### If Backend Won't Start:
1. **Check if port 5000 is in use:**
   ```bash
   netstat -an | findstr ":5000"
   ```

2. **Check backend dependencies:**
   ```bash
   cd backend
   npm install
   ```

3. **Check backend environment:**
   ```bash
   # Make sure backend/.env exists
   dir backend\.env
   ```

4. **Check for errors in backend console:**
   - Look for MongoDB connection errors
   - Look for missing module errors
   - Look for port binding errors

### If Frontend Won't Start:
1. **Check if port 5173 is in use:**
   ```bash
   netstat -an | findstr ":5173"
   ```

2. **Check frontend dependencies:**
   ```bash
   npm install
   ```

3. **Check frontend environment:**
   ```bash
   # Make sure .env exists
   dir .env
   ```

### Common Issues:

1. **Port Already in Use:**
   ```bash
   # Find what's using the port
   netstat -ano | findstr ":5000"
   netstat -ano | findstr ":5173"
   
   # Kill the process (replace PID with actual process ID)
   taskkill /f /pid PID
   ```

2. **MongoDB Not Running:**
   - The backend will work in demo mode without MongoDB
   - Check the backend console for database connection messages

3. **Missing Dependencies:**
   ```bash
   # Frontend
   npm install
   
   # Backend
   cd backend
   npm install
   ```

4. **Environment Files Missing:**
   ```bash
   # Create frontend .env
   copy env.example .env
   
   # Create backend .env
   copy backend\env.example backend\.env
   ```

## Quick Test Commands

### Test Backend Health:
```bash
curl http://localhost:5000/api/health
```

### Test Frontend:
```bash
curl http://localhost:5173
```

### Check Running Processes:
```bash
tasklist /fi "imagename eq node.exe"
```

### Check Port Usage:
```bash
netstat -an | findstr ":5000"
netstat -an | findstr ":5173"
```

## Alternative Start Methods

### Method 1: Using PowerShell
```powershell
# Start backend
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd backend; npm run dev"

# Start frontend (in new PowerShell window)
Start-Process powershell -ArgumentList "-NoExit", "-Command", "npm run dev"
```

### Method 2: Using Windows Terminal
1. Open Windows Terminal
2. Split the terminal (Ctrl+Shift+D)
3. In left pane: `cd backend && npm run dev`
4. In right pane: `npm run dev`

### Method 3: Using VS Code Terminal
1. Open VS Code
2. Open terminal (Ctrl+`)
3. Split terminal (Ctrl+Shift+5)
4. In first terminal: `cd backend && npm run dev`
5. In second terminal: `npm run dev`

## Success Indicators

✅ **Backend Running:** You see "Server running on http://localhost:5000"  
✅ **Frontend Running:** You see "VITE v5.4.19 ready in 1658 ms"  
✅ **Health Check:** `http://localhost:5000/api/health` returns JSON  
✅ **Frontend Access:** `http://localhost:5173` shows the app  

If you're still having issues, run the debug script:
```bash
debug-start.bat
``` 
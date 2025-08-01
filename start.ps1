# ElderCare Support Portal Startup Script
Write-Host "Starting ElderCare Support Portal..." -ForegroundColor Green
Write-Host ""

# Check if Node.js is installed
try {
    $nodeVersion = node --version
    Write-Host "Node.js version: $nodeVersion" -ForegroundColor Cyan
} catch {
    Write-Host "Error: Node.js is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Node.js from https://nodejs.org/" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if npm is installed
try {
    $npmVersion = npm --version
    Write-Host "npm version: $npmVersion" -ForegroundColor Cyan
} catch {
    Write-Host "Error: npm is not installed or not in PATH" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Install dependencies if node_modules doesn't exist
if (-not (Test-Path "node_modules")) {
    Write-Host "Installing dependencies..." -ForegroundColor Yellow
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Error: Failed to install dependencies" -ForegroundColor Red
        Read-Host "Press Enter to exit"
        exit 1
    }
}

# Start the backend server in a new window
Write-Host "Starting backend server on http://127.0.0.1:5000 ..." -ForegroundColor Green
Start-Process powershell -ArgumentList '-NoExit', '-Command', 'cd backend; if (!(Test-Path node_modules)) { npm install }; node index.js'

# Start the frontend server in a new window
Write-Host "Starting frontend (Vite) on http://127.0.0.1:5174 ..." -ForegroundColor Green
Start-Process powershell -ArgumentList '-NoExit', '-Command', 'if (!(Test-Path node_modules)) { npm install }; npm run dev'

# Open browser to frontend
Start-Process "http://127.0.0.1:5174"

Write-Host ""
Write-Host "=============================" -ForegroundColor Cyan
Write-Host "ElderCare Support Portal is starting!" -ForegroundColor Green
Write-Host "Backend:  http://127.0.0.1:5000" -ForegroundColor Cyan
Write-Host "Frontend: http://127.0.0.1:5174" -ForegroundColor Cyan
Write-Host "=============================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press Ctrl+C to stop the servers" -ForegroundColor Yellow 
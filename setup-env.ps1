# ElderCare Support Portal Environment Setup Script
# This script creates all necessary .env files and ensures proper configuration

Write-Host "🚀 ElderCare Support Portal Environment Setup" -ForegroundColor Green
Write-Host "================================================" -ForegroundColor Green

# Function to create .env file if it doesn't exist
function Create-EnvFile {
    param(
        [string]$SourceFile,
        [string]$TargetFile,
        [string]$Description
    )
    
    if (Test-Path $TargetFile) {
        Write-Host "✅ $Description already exists" -ForegroundColor Yellow
    } else {
        if (Test-Path $SourceFile) {
            Copy-Item $SourceFile $TargetFile
            Write-Host "✅ Created $Description" -ForegroundColor Green
        } else {
            Write-Host "❌ Source file $SourceFile not found" -ForegroundColor Red
        }
    }
}

# Create frontend .env file
Write-Host "`n📁 Setting up frontend environment..." -ForegroundColor Cyan
Create-EnvFile "env.example" ".env" "Frontend .env file"

# Create backend .env file
Write-Host "`n📁 Setting up backend environment..." -ForegroundColor Cyan
Create-EnvFile "backend/env.example" "backend/.env" "Backend .env file"

# Check if MongoDB is running (optional)
Write-Host "`n🔍 Checking MongoDB status..." -ForegroundColor Cyan
try {
    $mongoProcess = Get-Process -Name "mongod" -ErrorAction SilentlyContinue
    if ($mongoProcess) {
        Write-Host "✅ MongoDB is running" -ForegroundColor Green
    } else {
        Write-Host "⚠️ MongoDB is not running" -ForegroundColor Yellow
        Write-Host "💡 You can install MongoDB locally or use MongoDB Atlas" -ForegroundColor Cyan
        Write-Host "💡 For development, the app will work in demo mode without MongoDB" -ForegroundColor Cyan
    }
} catch {
    Write-Host "⚠️ Could not check MongoDB status" -ForegroundColor Yellow
}

# Check Node.js installation
Write-Host "`n🔍 Checking Node.js installation..." -ForegroundColor Cyan
try {
    $nodeVersion = node --version
    Write-Host "✅ Node.js version: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Node.js is not installed or not in PATH" -ForegroundColor Red
    Write-Host "💡 Please install Node.js from https://nodejs.org/" -ForegroundColor Cyan
    exit 1
}

# Check npm installation
Write-Host "`n🔍 Checking npm installation..." -ForegroundColor Cyan
try {
    $npmVersion = npm --version
    Write-Host "✅ npm version: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ npm is not installed or not in PATH" -ForegroundColor Red
    exit 1
}

# Install dependencies
Write-Host "`n📦 Installing frontend dependencies..." -ForegroundColor Cyan
if (Test-Path "node_modules") {
    Write-Host "✅ Frontend dependencies already installed" -ForegroundColor Yellow
} else {
    npm install
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Frontend dependencies installed successfully" -ForegroundColor Green
    } else {
        Write-Host "❌ Failed to install frontend dependencies" -ForegroundColor Red
    }
}

Write-Host "`n📦 Installing backend dependencies..." -ForegroundColor Cyan
if (Test-Path "backend/node_modules") {
    Write-Host "✅ Backend dependencies already installed" -ForegroundColor Yellow
} else {
    Set-Location backend
    npm install
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Backend dependencies installed successfully" -ForegroundColor Green
    } else {
        Write-Host "❌ Failed to install backend dependencies" -ForegroundColor Red
    }
    Set-Location ..
}

# Display configuration summary
Write-Host "`n📋 Configuration Summary" -ForegroundColor Green
Write-Host "========================" -ForegroundColor Green
Write-Host "Frontend URL: http://localhost:5173" -ForegroundColor Cyan
Write-Host "Backend URL: http://localhost:5000" -ForegroundColor Cyan
Write-Host "Health Check: http://localhost:5000/api/health" -ForegroundColor Cyan

Write-Host "`n🚀 You can now start the application using:" -ForegroundColor Green
Write-Host "   • start.bat (Windows)" -ForegroundColor White
Write-Host "   • start.ps1 (PowerShell)" -ForegroundColor White
Write-Host "   • npm run dev (Frontend only)" -ForegroundColor White
Write-Host "   • cd backend && npm run dev (Backend only)" -ForegroundColor White

Write-Host "`n💡 Tips:" -ForegroundColor Yellow
Write-Host "   • The app will work in demo mode if MongoDB is not available" -ForegroundColor White
Write-Host "   • Check the .env files to customize settings" -ForegroundColor White
Write-Host "   • Use MongoDB Atlas for cloud database" -ForegroundColor White

Write-Host "`n✅ Environment setup completed!" -ForegroundColor Green 
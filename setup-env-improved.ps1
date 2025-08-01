# ElderCare Support Portal - Improved Environment Setup Script
# This script creates all necessary .env files with comprehensive configuration

Write-Host "🚀 ElderCare Support Portal - Environment Setup" -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Green

# Function to create .env file if it doesn't exist
function Create-EnvFile {
    param(
        [string]$SourceFile,
        [string]$TargetFile,
        [string]$Description,
        [string]$Environment = "default"
    )
    
    if (Test-Path $TargetFile) {
        Write-Host "✅ $Description already exists" -ForegroundColor Yellow
        Write-Host "💡 You may want to update it with new settings from $SourceFile" -ForegroundColor Cyan
    } else {
        if (Test-Path $SourceFile) {
            Copy-Item $SourceFile $TargetFile
            Write-Host "✅ Created $Description" -ForegroundColor Green
            
            # Update the file with environment-specific settings
            if ($Environment -eq "development") {
                Write-Host "🔧 Configuring for development environment..." -ForegroundColor Cyan
                $content = Get-Content $TargetFile
                $content = $content -replace "NODE_ENV=development", "NODE_ENV=development"
                $content = $content -replace "DEBUG_MODE=true", "DEBUG_MODE=true"
                $content = $content -replace "ENABLE_MOCK_DATA=true", "ENABLE_MOCK_DATA=true"
                $content | Set-Content $TargetFile
            }
        } else {
            Write-Host "❌ Source file $SourceFile not found" -ForegroundColor Red
        }
    }
}

# Function to validate environment configuration
function Test-EnvironmentConfig {
    param([string]$EnvFile)
    
    if (Test-Path $EnvFile) {
        $content = Get-Content $EnvFile
        $requiredVars = @("PORT", "NODE_ENV", "JWT_SECRET")
        
        foreach ($var in $requiredVars) {
            if ($content -match "^$var=") {
                Write-Host "✅ $var is configured" -ForegroundColor Green
            } else {
                Write-Host "⚠️ $var is missing" -ForegroundColor Yellow
            }
        }
    }
}

# Create frontend .env file
Write-Host "`n📁 Setting up frontend environment..." -ForegroundColor Cyan
Create-EnvFile "env.example" ".env" "Frontend .env file"

# Create backend .env file
Write-Host "`n📁 Setting up backend environment..." -ForegroundColor Cyan
Create-EnvFile "backend/env.example" "backend/.env" "Backend .env file"

# Create development-specific backend .env file
Write-Host "`n📁 Setting up development backend environment..." -ForegroundColor Cyan
Create-EnvFile "backend/env.development" "backend/.env.development" "Development backend .env file" "development"

# Validate configurations
Write-Host "`n🔍 Validating configurations..." -ForegroundColor Cyan
Test-EnvironmentConfig ".env"
Test-EnvironmentConfig "backend/.env"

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

# Create necessary directories
Write-Host "`n📁 Creating necessary directories..." -ForegroundColor Cyan
$directories = @(
    "backend/uploads",
    "backend/uploads/dev",
    "backend/logs",
    "backend/logs/dev"
)

foreach ($dir in $directories) {
    if (!(Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
        Write-Host "✅ Created directory: $dir" -ForegroundColor Green
    } else {
        Write-Host "✅ Directory exists: $dir" -ForegroundColor Yellow
    }
}

# Display configuration summary
Write-Host "`n📋 Configuration Summary" -ForegroundColor Green
Write-Host "========================" -ForegroundColor Green
Write-Host "Frontend URL: http://localhost:5173" -ForegroundColor Cyan
Write-Host "Backend URL: http://localhost:5000" -ForegroundColor Cyan
Write-Host "Health Check: http://localhost:5000/api/health" -ForegroundColor Cyan
Write-Host "API Documentation: http://localhost:5000/api/docs" -ForegroundColor Cyan

Write-Host "`n🚀 You can now start the application using:" -ForegroundColor Green
Write-Host "   • start.bat (Windows)" -ForegroundColor White
Write-Host "   • start.ps1 (PowerShell)" -ForegroundColor White
Write-Host "   • npm run dev (Frontend only)" -ForegroundColor White
Write-Host "   • cd backend && npm run dev (Backend only)" -ForegroundColor White

Write-Host "`n💡 Environment Features:" -ForegroundColor Yellow
Write-Host "   • Comprehensive security settings" -ForegroundColor White
Write-Host "   • Feature flags for easy toggling" -ForegroundColor White
Write-Host "   • Development-optimized settings" -ForegroundColor White
Write-Host "   • CORS configured for multiple ports" -ForegroundColor White
Write-Host "   • Rate limiting and file upload settings" -ForegroundColor White
Write-Host "   • Optional email/SMS integration" -ForegroundColor White

Write-Host "`n🔧 Customization:" -ForegroundColor Yellow
Write-Host "   • Edit .env files to customize settings" -ForegroundColor White
Write-Host "   • Use backend/.env.development for dev-specific settings" -ForegroundColor White
Write-Host "   • Feature flags can be toggled in .env files" -ForegroundColor White

Write-Host "`n✅ Environment setup completed!" -ForegroundColor Green 
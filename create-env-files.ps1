Write-Host "Creating .env files for ElderCare Support..." -ForegroundColor Green

Write-Host ""
Write-Host "Creating backend .env file..." -ForegroundColor Yellow
if (-not (Test-Path "backend\.env")) {
    Copy-Item "backend\env.example" "backend\.env"
    Write-Host "Backend .env file created successfully!" -ForegroundColor Green
} else {
    Write-Host "Backend .env file already exists." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Creating frontend .env file..." -ForegroundColor Yellow
if (-not (Test-Path ".env")) {
    Copy-Item "env.example" ".env"
    Write-Host "Frontend .env file created successfully!" -ForegroundColor Green
} else {
    Write-Host "Frontend .env file already exists." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Environment files setup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Please review and modify the .env files if needed:" -ForegroundColor Cyan
Write-Host "- backend\.env - Backend configuration" -ForegroundColor White
Write-Host "- .env - Frontend configuration" -ForegroundColor White
Write-Host ""
Read-Host "Press Enter to continue" 
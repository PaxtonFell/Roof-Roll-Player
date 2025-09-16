# PowerShell script to run the Voice Only Roofing Role Play server continuously

Write-Host "Starting Voice Only Roofing Role Play Server..." -ForegroundColor Green
Write-Host ""

# Check if Node.js is available
try {
    $nodeVersion = node --version 2>$null
    if ($LASTEXITCODE -ne 0) {
        throw "Node.js not found"
    }
} catch {
    Write-Host "Node.js not found. Starting HTML demo instead..." -ForegroundColor Yellow
    Write-Host ""
    Start-Process index.html
    Write-Host "HTML demo opened in browser." -ForegroundColor Green
    Write-Host ""
    Write-Host "To run the full React Native version:" -ForegroundColor Cyan
    Write-Host "1. Install Node.js from https://nodejs.org/" -ForegroundColor White
    Write-Host "2. Run install.ps1" -ForegroundColor White
    Write-Host "3. Run this script again" -ForegroundColor White
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 0
}

# Check if dependencies are installed
if (-not (Test-Path "node_modules")) {
    Write-Host "Dependencies not found. Installing..." -ForegroundColor Yellow
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Failed to install dependencies. Starting HTML demo instead..." -ForegroundColor Red
        Start-Process index.html
        Read-Host "Press Enter to exit"
        exit 1
    }
}

Write-Host "Starting Expo development server..." -ForegroundColor Green
Write-Host ""
Write-Host "The server will run continuously. Press Ctrl+C to stop." -ForegroundColor Cyan
Write-Host ""
Write-Host "Once started, you can:" -ForegroundColor Cyan
Write-Host "- Press 'w' to open in web browser" -ForegroundColor White
Write-Host "- Press 'a' to open on Android device" -ForegroundColor White
Write-Host "- Press 'i' to open on iOS device" -ForegroundColor White
Write-Host "- Scan the QR code with Expo Go app on your phone" -ForegroundColor White
Write-Host ""

try {
    npm start
} catch {
    Write-Host "Server stopped." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Server stopped." -ForegroundColor Yellow
Read-Host "Press Enter to exit"

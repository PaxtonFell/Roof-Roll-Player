@echo off
echo Starting Voice Only Roofing Role Play Server...
echo.

REM Check if Node.js is available
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Node.js not found. Starting HTML demo instead...
    echo.
    start index.html
    echo HTML demo opened in browser.
    echo.
    echo To run the full React Native version:
    echo 1. Install Node.js from https://nodejs.org/
    echo 2. Run install.bat
    echo 3. Run this script again
    echo.
    pause
    exit /b 0
)

REM Check if dependencies are installed
if not exist "node_modules" (
    echo Dependencies not found. Installing...
    npm install
    if %errorlevel% neq 0 (
        echo Failed to install dependencies. Starting HTML demo instead...
        start index.html
        pause
        exit /b 1
    )
)

echo Starting Expo development server...
echo.
echo The server will run continuously. Press Ctrl+C to stop.
echo.
echo Once started, you can:
echo - Press 'w' to open in web browser
echo - Press 'a' to open on Android device
echo - Press 'i' to open on iOS device
echo - Scan the QR code with Expo Go app on your phone
echo.

npm start

echo.
echo Server stopped.
pause

@echo off
echo Setting up GitHub repository for Voice Only Roofing Role Play...
echo.

echo Step 1: Create a new repository on GitHub
echo ========================================
echo 1. Go to https://github.com/new
echo 2. Repository name: voice-role-play
echo 3. Description: Voice Only Roofing Role Play - React Native web app for practicing sales calls
echo 4. Make it Public
echo 5. DO NOT initialize with README, .gitignore, or license (we already have these)
echo 6. Click "Create repository"
echo.

echo Step 2: Copy the repository URL
echo ===============================
echo After creating the repository, GitHub will show you a URL like:
echo https://github.com/YOUR_USERNAME/voice-role-play.git
echo.
echo Copy this URL and press Enter when ready...
pause

echo.
echo Step 3: Enter your GitHub repository URL
echo =======================================
set /p REPO_URL="Enter your GitHub repository URL: "

if "%REPO_URL%"=="" (
    echo No URL provided. Exiting.
    pause
    exit /b 1
)

echo.
echo Step 4: Adding remote origin and pushing to GitHub
echo =================================================
echo Adding remote origin...
git remote add origin %REPO_URL%

if %errorlevel% neq 0 (
    echo Warning: Remote origin might already exist. Continuing...
)

echo.
echo Pushing to GitHub...
git branch -M main
git push -u origin main

if %errorlevel% neq 0 (
    echo.
    echo Error: Failed to push to GitHub. This might be because:
    echo 1. The repository URL is incorrect
    echo 2. You need to authenticate with GitHub
    echo 3. The repository already has content
    echo.
    echo Please check the repository URL and try again.
    echo.
    pause
    exit /b 1
)

echo.
echo ✅ Successfully pushed to GitHub!
echo.
echo Your repository is now available at: %REPO_URL%
echo.
echo You can now:
echo - View your code on GitHub
echo - Share the repository with others
echo - Clone it on other machines
echo - Set up GitHub Pages for the HTML demo
echo.
pause

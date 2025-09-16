# PowerShell script to push Voice Only Roofing Role Play to GitHub

Write-Host "Setting up GitHub repository for Voice Only Roofing Role Play..." -ForegroundColor Green
Write-Host ""

Write-Host "Step 1: Create a new repository on GitHub" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "1. Go to https://github.com/new" -ForegroundColor White
Write-Host "2. Repository name: voice-role-play" -ForegroundColor White
Write-Host "3. Description: Voice Only Roofing Role Play - React Native web app for practicing sales calls" -ForegroundColor White
Write-Host "4. Make it Public" -ForegroundColor White
Write-Host "5. DO NOT initialize with README, .gitignore, or license (we already have these)" -ForegroundColor White
Write-Host "6. Click 'Create repository'" -ForegroundColor White
Write-Host ""

Write-Host "Step 2: Copy the repository URL" -ForegroundColor Cyan
Write-Host "===============================" -ForegroundColor Cyan
Write-Host "After creating the repository, GitHub will show you a URL like:" -ForegroundColor White
Write-Host "https://github.com/YOUR_USERNAME/voice-role-play.git" -ForegroundColor Yellow
Write-Host ""
Read-Host "Press Enter when ready to continue"

Write-Host ""
Write-Host "Step 3: Enter your GitHub repository URL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
$repoUrl = Read-Host "Enter your GitHub repository URL"

if ([string]::IsNullOrWhiteSpace($repoUrl)) {
    Write-Host "No URL provided. Exiting." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "Step 4: Adding remote origin and pushing to GitHub" -ForegroundColor Cyan
Write-Host "=================================================" -ForegroundColor Cyan
Write-Host "Adding remote origin..." -ForegroundColor Yellow

try {
    git remote add origin $repoUrl
    Write-Host "Remote origin added successfully." -ForegroundColor Green
} catch {
    Write-Host "Warning: Remote origin might already exist. Continuing..." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Pushing to GitHub..." -ForegroundColor Yellow

try {
    git branch -M main
    git push -u origin main
    
    Write-Host ""
    Write-Host "✅ Successfully pushed to GitHub!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Your repository is now available at: $repoUrl" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "You can now:" -ForegroundColor Cyan
    Write-Host "- View your code on GitHub" -ForegroundColor White
    Write-Host "- Share the repository with others" -ForegroundColor White
    Write-Host "- Clone it on other machines" -ForegroundColor White
    Write-Host "- Set up GitHub Pages for the HTML demo" -ForegroundColor White
    Write-Host ""
    
} catch {
    Write-Host ""
    Write-Host "Error: Failed to push to GitHub. This might be because:" -ForegroundColor Red
    Write-Host "1. The repository URL is incorrect" -ForegroundColor White
    Write-Host "2. You need to authenticate with GitHub" -ForegroundColor White
    Write-Host "3. The repository already has content" -ForegroundColor White
    Write-Host ""
    Write-Host "Please check the repository URL and try again." -ForegroundColor Yellow
    Write-Host ""
}

Read-Host "Press Enter to exit"

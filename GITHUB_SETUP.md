# GitHub Setup Guide

Your Voice Only Roofing Role Play project is ready to be pushed to GitHub! Here's how to do it:

## 🚀 Quick Setup (Recommended)

### Option 1: Use the Automated Scripts

**Windows Command Prompt:**
```cmd
push-to-github.bat
```

**PowerShell:**
```powershell
.\push-to-github.ps1
```

These scripts will guide you through the entire process step by step.

## 📋 Manual Setup Steps

### Step 1: Create GitHub Repository

1. Go to [https://github.com/new](https://github.com/new)
2. **Repository name:** `voice-role-play`
3. **Description:** `Voice Only Roofing Role Play - React Native web app for practicing sales calls`
4. **Visibility:** Public
5. **Important:** DO NOT check "Add a README file", "Add .gitignore", or "Choose a license" (we already have these)
6. Click **"Create repository"**

### Step 2: Get Repository URL

After creating the repository, GitHub will show you a URL like:
```
https://github.com/YOUR_USERNAME/voice-role-play.git
```

Copy this URL - you'll need it in the next step.

### Step 3: Push to GitHub

Run these commands in your terminal (replace `YOUR_REPO_URL` with your actual URL):

```bash
# Add the remote repository
git remote add origin YOUR_REPO_URL

# Rename the default branch to 'main'
git branch -M main

# Push to GitHub
git push -u origin main
```

## 🔧 Troubleshooting

### Authentication Issues

If you get authentication errors, you may need to:

1. **Use Personal Access Token:**
   - Go to GitHub Settings > Developer settings > Personal access tokens
   - Generate a new token with `repo` permissions
   - Use the token as your password when prompted

2. **Use SSH (Alternative):**
   - Set up SSH keys on GitHub
   - Use the SSH URL instead of HTTPS

### Repository Already Exists

If the remote already exists:
```bash
git remote set-url origin YOUR_REPO_URL
```

### Branch Issues

If you get branch-related errors:
```bash
git branch -M main
git push -u origin main
```

## 📁 What's Being Pushed

Your repository will include:

- ✅ **Complete React Native app** with Expo configuration
- ✅ **HTML demo** that works without dependencies
- ✅ **Install scripts** for easy setup
- ✅ **Server scripts** for continuous running
- ✅ **Comprehensive documentation**
- ✅ **GitHub push scripts** for easy deployment

## 🌐 After Pushing

Once your code is on GitHub, you can:

1. **View your repository** at `https://github.com/YOUR_USERNAME/voice-role-play`
2. **Share the repository** with others
3. **Set up GitHub Pages** to host the HTML demo
4. **Clone on other machines** using `git clone YOUR_REPO_URL`
5. **Collaborate** with others by adding them as collaborators

## 🎯 GitHub Pages Setup (Optional)

To host the HTML demo on GitHub Pages:

1. Go to your repository settings
2. Scroll to "Pages" section
3. Source: Deploy from a branch
4. Branch: main
5. Folder: / (root)
6. Save

Your HTML demo will be available at:
`https://YOUR_USERNAME.github.io/voice-role-play/`

## 📞 Need Help?

If you encounter any issues:

1. Check the error messages carefully
2. Ensure your GitHub repository URL is correct
3. Make sure you have the necessary permissions
4. Try the automated scripts first - they handle most common issues

Your project is ready to go live on GitHub! 🎉

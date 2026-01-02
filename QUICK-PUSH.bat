@echo off
echo ========================================
echo   ViralVideoAI - Quick Git Push
echo ========================================
echo.

REM Check if Git is installed
where git >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Git not found! Please restart your terminal.
    echo.
    echo Steps:
    echo 1. Close this window
    echo 2. Open NEW PowerShell/Command Prompt
    echo 3. Run this script again
    pause
    exit /b 1
)

echo [OK] Git found!
echo.

REM Change to project directory
cd /d "%~dp0"
echo Current directory: %CD%
echo.

REM Initialize Git if needed
if not exist ".git" (
    echo [1/6] Initializing Git repository...
    git init
    echo [OK] Git initialized
) else (
    echo [1/6] Git repository already exists
)
echo.

REM Configure Git if needed
git config user.name >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [2/6] Git configuration needed
    set /p GIT_NAME="Enter your name: "
    set /p GIT_EMAIL="Enter your email: "
    git config --global user.name "!GIT_NAME!"
    git config --global user.email "!GIT_EMAIL!"
    echo [OK] Git configured
) else (
    echo [2/6] Git already configured
)
echo.

REM Add all files
echo [3/6] Adding all files...
git add .
echo [OK] Files added
echo.

REM Commit
echo [4/6] Creating commit...
git commit -m "Initial commit: Complete ViralVideoAI documentation - PRD, UI, Style Guide, Tech Stack, Components, Roadmap, API Docs, Tips - Ready for development"
if %ERRORLEVEL% EQU 0 (
    echo [OK] Commit created
) else (
    echo [INFO] No changes to commit or already committed
)
echo.

REM Check if remote exists
git remote get-url origin >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [5/6] Setting up remote repository...
    echo.
    echo You need to create a repository on GitHub/GitLab first!
    echo.
    echo Steps:
    echo 1. Go to https://github.com/new (or GitLab)
    echo 2. Create new repository (e.g., "viralvideoai")
    echo 3. Copy the repository URL
    echo.
    set /p REPO_URL="Paste your repository URL here: "
    
    if "!REPO_URL!"=="" (
        echo [ERROR] No URL provided. Exiting.
        pause
        exit /b 1
    )
    
    git remote add origin !REPO_URL!
    echo [OK] Remote added: !REPO_URL!
) else (
    echo [5/6] Remote repository already configured
)
echo.

REM Rename branch to main
echo [6/6] Preparing to push...
git branch -M main
echo.

REM Push
echo ========================================
echo   Pushing to remote repository...
echo ========================================
echo.

git push -u origin main

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   SUCCESS! Code pushed to Git
    echo ========================================
    echo.
    echo Your repository is now online!
    echo Check it on GitHub/GitLab
    echo.
) else (
    echo.
    echo ========================================
    echo   PUSH FAILED
    echo ========================================
    echo.
    echo Possible reasons:
    echo - Authentication failed (need Personal Access Token or SSH key)
    echo - Repository URL incorrect
    echo - No internet connection
    echo.
    echo For help, see GIT_GUIDE.md
    echo.
)

pause


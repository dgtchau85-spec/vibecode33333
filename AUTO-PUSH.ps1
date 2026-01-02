# ViralVideoAI - Automatic Git Setup and Push Script
# Run this in a NEW PowerShell window (after restart)

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   ViralVideoAI - Auto Git Push Script        ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Function to check Git
function Test-GitInstalled {
    try {
        $null = git --version 2>&1
        return $true
    } catch {
        return $false
    }
}

# Check Git installation
Write-Host "🔍 Checking Git installation..." -ForegroundColor Yellow
if (-not (Test-GitInstalled)) {
    Write-Host "❌ Git not found!" -ForegroundColor Red
    Write-Host ""
    Write-Host "⚠️  PLEASE DO THIS:" -ForegroundColor Yellow
    Write-Host "1. Close this PowerShell window" -ForegroundColor White
    Write-Host "2. Open NEW PowerShell (as Administrator)" -ForegroundColor White
    Write-Host "3. Run this script again" -ForegroundColor White
    Write-Host ""
    Write-Host "Press any key to exit..."
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

Write-Host "✅ Git is installed!" -ForegroundColor Green
Write-Host ""

# Navigate to project directory
$projectPath = "D:\VIBE\khoa3"
if (Test-Path $projectPath) {
    Set-Location $projectPath
    Write-Host "✅ Changed to project directory: $projectPath" -ForegroundColor Green
} else {
    Write-Host "❌ Project directory not found: $projectPath" -ForegroundColor Red
    exit 1
}
Write-Host ""

# Initialize Git repository
Write-Host "📦 Step 1: Initializing Git repository..." -ForegroundColor Yellow
if (-not (Test-Path ".git")) {
    git init
    Write-Host "✅ Git repository initialized" -ForegroundColor Green
} else {
    Write-Host "✅ Git repository already exists" -ForegroundColor Green
}
Write-Host ""

# Check and configure Git
Write-Host "⚙️  Step 2: Configuring Git..." -ForegroundColor Yellow
$userName = git config --global user.name 2>$null
$userEmail = git config --global user.email 2>$null

if ([string]::IsNullOrEmpty($userName) -or [string]::IsNullOrEmpty($userEmail)) {
    Write-Host "📝 Git configuration needed!" -ForegroundColor Cyan
    Write-Host ""
    
    $name = Read-Host "👤 Enter your name"
    $email = Read-Host "📧 Enter your email"
    
    git config --global user.name "$name"
    git config --global user.email "$email"
    
    Write-Host "✅ Git configured successfully" -ForegroundColor Green
} else {
    Write-Host "✅ Git already configured: $userName <$userEmail>" -ForegroundColor Green
}
Write-Host ""

# Add all files
Write-Host "➕ Step 3: Adding all files to Git..." -ForegroundColor Yellow
git add .
Write-Host "✅ All files added" -ForegroundColor Green
Write-Host ""

# Show what will be committed
Write-Host "📋 Files to be committed:" -ForegroundColor Cyan
git status --short
Write-Host ""

# Create commit
Write-Host "💾 Step 4: Creating commit..." -ForegroundColor Yellow
$commitMessage = @"
Initial commit: Complete ViralVideoAI Documentation

✅ Complete Documentation Set:
- PRD.md (Product Requirements)
- UI.md (UI Specifications with styling)
- style.md (Complete Design System & Style Guide)
- TECH_STACK.md (Technology Stack)
- COMPONENTS.md (Component Library)
- ROADMAP.md (12-week Implementation Plan)
- API_DESIGN.md (Complete API Documentation)
- TIPS.md (Tips & Tricks)
- README.md (Master Documentation Index)
- Git helper files

📊 Stats:
- 14 files
- 30,000+ lines of documentation
- Ready for development

🚀 Project: ViralVideoAI
🎯 Status: Ready to build!
"@

git commit -m "$commitMessage"

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Commit created successfully!" -ForegroundColor Green
} else {
    Write-Host "⚠️  No changes to commit (already committed)" -ForegroundColor Yellow
}
Write-Host ""

# Check for remote
Write-Host "🌐 Step 5: Setting up remote repository..." -ForegroundColor Yellow
$hasRemote = git remote get-url origin 2>$null

if ([string]::IsNullOrEmpty($hasRemote)) {
    Write-Host ""
    Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Magenta
    Write-Host "║        CREATE GITHUB REPOSITORY NOW!          ║" -ForegroundColor Magenta
    Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Magenta
    Write-Host ""
    Write-Host "📝 Quick Steps:" -ForegroundColor Cyan
    Write-Host "1. Go to: https://github.com/new" -ForegroundColor White
    Write-Host "2. Repository name: viralvideoai" -ForegroundColor White
    Write-Host "3. Choose Public or Private" -ForegroundColor White
    Write-Host "4. DON'T tick 'Add README'" -ForegroundColor Red
    Write-Host "5. Click 'Create repository'" -ForegroundColor White
    Write-Host "6. Copy the repository URL" -ForegroundColor White
    Write-Host ""
    Write-Host "Example URL: https://github.com/username/viralvideoai.git" -ForegroundColor Gray
    Write-Host ""
    
    $repoUrl = Read-Host "📎 Paste your repository URL here"
    
    if ([string]::IsNullOrEmpty($repoUrl)) {
        Write-Host "❌ No URL provided. Exiting..." -ForegroundColor Red
        Write-Host ""
        Write-Host "Press any key to exit..."
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        exit 1
    }
    
    git remote add origin $repoUrl
    Write-Host "✅ Remote repository added: $repoUrl" -ForegroundColor Green
} else {
    Write-Host "✅ Remote repository already configured: $hasRemote" -ForegroundColor Green
}
Write-Host ""

# Rename branch to main
Write-Host "🔄 Step 6: Preparing branch..." -ForegroundColor Yellow
git branch -M main
Write-Host "✅ Branch renamed to 'main'" -ForegroundColor Green
Write-Host ""

# Push to remote
Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║            PUSHING TO GITHUB...               ║" -ForegroundColor Green
Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""
Write-Host "⬆️  Pushing to remote repository..." -ForegroundColor Yellow
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║          🎉 SUCCESS! CODE PUSHED! 🎉         ║" -ForegroundColor Green
    Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    Write-Host "✅ Your code is now on GitHub!" -ForegroundColor Green
    Write-Host "✅ Visit your repository to see the files" -ForegroundColor Green
    Write-Host ""
    Write-Host "🎯 Next Steps:" -ForegroundColor Cyan
    Write-Host "1. Add repository description on GitHub" -ForegroundColor White
    Write-Host "2. Add topics: ai, video-processing, nextjs, fastapi" -ForegroundColor White
    Write-Host "3. Star your repository ⭐" -ForegroundColor White
    Write-Host "4. Start coding! Follow ROADMAP.md" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "╔═══════════════════════════════════════════════╗" -ForegroundColor Red
    Write-Host "║              ⚠️  PUSH FAILED ⚠️              ║" -ForegroundColor Red
    Write-Host "╚═══════════════════════════════════════════════╝" -ForegroundColor Red
    Write-Host ""
    Write-Host "❌ Push failed. Possible reasons:" -ForegroundColor Red
    Write-Host ""
    Write-Host "🔐 Authentication Issue:" -ForegroundColor Yellow
    Write-Host "   You need a Personal Access Token (not password)" -ForegroundColor White
    Write-Host ""
    Write-Host "📝 How to fix:" -ForegroundColor Cyan
    Write-Host "   1. Go to: https://github.com/settings/tokens" -ForegroundColor White
    Write-Host "   2. Generate new token (classic)" -ForegroundColor White
    Write-Host "   3. Select scope: repo" -ForegroundColor White
    Write-Host "   4. Generate and COPY the token" -ForegroundColor White
    Write-Host "   5. Run: git push -u origin main" -ForegroundColor White
    Write-Host "   6. Use token as password" -ForegroundColor White
    Write-Host ""
    Write-Host "📖 OR use GitHub Desktop (easier):" -ForegroundColor Cyan
    Write-Host "   Download: https://desktop.github.com" -ForegroundColor White
    Write-Host ""
    Write-Host "📚 For more help, see: GIT_GUIDE.md or PUSH-INSTRUCTIONS.md" -ForegroundColor Gray
    Write-Host ""
}

Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")


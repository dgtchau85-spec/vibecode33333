# Git Setup and Initial Commit Script
# Run this after restarting PowerShell

Write-Host "🚀 ViralVideoAI - Git Setup Script" -ForegroundColor Cyan
Write-Host "=================================" -ForegroundColor Cyan
Write-Host ""

# Check if git is available
try {
    $gitVersion = git --version
    Write-Host "✅ Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Git not found. Please restart PowerShell and try again." -ForegroundColor Red
    exit 1
}

# Initialize git repository if not already initialized
if (-not (Test-Path ".git")) {
    Write-Host "📦 Initializing Git repository..." -ForegroundColor Yellow
    git init
    Write-Host "✅ Git repository initialized" -ForegroundColor Green
} else {
    Write-Host "✅ Git repository already exists" -ForegroundColor Green
}

# Check git config
$userName = git config user.name
$userEmail = git config user.email

if (-not $userName -or -not $userEmail) {
    Write-Host ""
    Write-Host "⚙️  Git configuration needed" -ForegroundColor Yellow
    Write-Host "Please enter your information:"
    
    $name = Read-Host "Your Name"
    $email = Read-Host "Your Email"
    
    git config --global user.name "$name"
    git config --global user.email "$email"
    
    Write-Host "✅ Git configured" -ForegroundColor Green
} else {
    Write-Host "✅ Git already configured: $userName <$userEmail>" -ForegroundColor Green
}

Write-Host ""
Write-Host "📝 Adding files to Git..." -ForegroundColor Yellow

# Add all files
git add .

# Show status
Write-Host ""
Write-Host "📊 Git Status:" -ForegroundColor Cyan
git status --short

Write-Host ""
Write-Host "💬 Creating commit..." -ForegroundColor Yellow

# Commit with message
git commit -m "Initial commit: Complete ViralVideoAI documentation

✅ Product Requirements (PRD.md)
✅ UI Specifications (UI.md)
✅ Design System (style.md)
✅ Tech Stack (TECH_STACK.md)
✅ Component Library (COMPONENTS.md)
✅ Implementation Roadmap (ROADMAP.md)
✅ API Documentation (API_DESIGN.md)
✅ Tips & Tricks (TIPS.md)
✅ Master README (README.md)

Ready for development! 🚀"

Write-Host ""
Write-Host "✅ Commit created successfully!" -ForegroundColor Green

Write-Host ""
Write-Host "🌐 Next steps:" -ForegroundColor Cyan
Write-Host "1. Create a new repository on GitHub/GitLab/Bitbucket"
Write-Host "2. Run these commands:" -ForegroundColor Yellow
Write-Host ""
Write-Host "   git remote add origin <your-repository-url>" -ForegroundColor White
Write-Host "   git branch -M main" -ForegroundColor White
Write-Host "   git push -u origin main" -ForegroundColor White
Write-Host ""
Write-Host "Example:" -ForegroundColor Yellow
Write-Host "   git remote add origin https://github.com/yourusername/viralvideoai.git" -ForegroundColor White
Write-Host "   git branch -M main" -ForegroundColor White
Write-Host "   git push -u origin main" -ForegroundColor White
Write-Host ""
Write-Host "🎉 Done! Your project is ready to push!" -ForegroundColor Green


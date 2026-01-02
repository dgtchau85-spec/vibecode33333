# Git Setup & Push Guide

## 🚀 Quick Start

### Step 1: Restart PowerShell
**QUAN TRỌNG:** Đóng và mở lại PowerShell để Git hoạt động.

### Step 2: Chạy Script Tự Động
```powershell
cd D:\VIBE\khoa3
.\git-setup.ps1
```

Script sẽ tự động:
- ✅ Khởi tạo Git repository
- ✅ Cấu hình user name & email
- ✅ Add tất cả files
- ✅ Tạo initial commit

### Step 3: Tạo Repository trên GitHub/GitLab

#### GitHub:
1. Vào https://github.com/new
2. Tạo repository mới (VD: `viralvideoai`)
3. **KHÔNG** chọn "Initialize with README"
4. Click "Create repository"

#### GitLab:
1. Vào https://gitlab.com/projects/new
2. Tạo project mới
3. Click "Create project"

### Step 4: Connect và Push

Sau khi tạo repository, GitHub/GitLab sẽ cho bạn URL. Chạy:

```powershell
# Thay <your-repository-url> bằng URL của bạn
git remote add origin <your-repository-url>
git branch -M main
git push -u origin main
```

**Ví dụ với GitHub:**
```powershell
git remote add origin https://github.com/yourusername/viralvideoai.git
git branch -M main
git push -u origin main
```

**Ví dụ với GitLab:**
```powershell
git remote add origin https://gitlab.com/yourusername/viralvideoai.git
git branch -M main
git push -u origin main
```

---

## 📝 Manual Method (Nếu không muốn dùng script)

### 1. Initialize Repository
```powershell
cd D:\VIBE\khoa3
git init
```

### 2. Configure Git (Lần đầu tiên)
```powershell
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### 3. Add Files
```powershell
git add .
```

### 4. Commit
```powershell
git commit -m "Initial commit: Complete ViralVideoAI documentation"
```

### 5. Add Remote & Push
```powershell
git remote add origin <your-repository-url>
git branch -M main
git push -u origin main
```

---

## 🔧 Common Git Commands

### Check Status
```powershell
git status
```

### View Commit History
```powershell
git log --oneline
```

### Add Specific Files
```powershell
git add filename.md
git add *.md  # Add all markdown files
```

### Commit with Message
```powershell
git commit -m "Your commit message"
```

### Push Changes
```powershell
git push
```

### Pull Latest Changes
```powershell
git pull
```

### Create New Branch
```powershell
git checkout -b feature/new-feature
```

### Switch Branch
```powershell
git checkout main
git checkout feature/new-feature
```

### View Branches
```powershell
git branch
```

---

## 🚨 Troubleshooting

### Problem: Git not recognized
**Solution:** Restart PowerShell sau khi cài Git

### Problem: Authentication failed khi push
**Solutions:**

#### Option 1: HTTPS với Personal Access Token
1. Tạo Personal Access Token trên GitHub/GitLab
   - GitHub: Settings → Developer settings → Personal access tokens → Generate new token
   - GitLab: Preferences → Access Tokens → Add new token
2. Khi push, dùng token thay cho password

#### Option 2: SSH Key
```powershell
# Generate SSH key
ssh-keygen -t ed25519 -C "your.email@example.com"

# Copy public key
Get-Content ~/.ssh/id_ed25519.pub | Set-Clipboard

# Add to GitHub/GitLab
# GitHub: Settings → SSH and GPG keys → New SSH key
# GitLab: Preferences → SSH Keys → Add new key

# Use SSH URL instead of HTTPS
git remote set-url origin git@github.com:yourusername/viralvideoai.git
```

### Problem: Large files warning
**Solution:** Add to `.gitignore` or use Git LFS
```powershell
# Install Git LFS
git lfs install

# Track large files
git lfs track "*.mp4"
git lfs track "*.mov"

# Add .gitattributes
git add .gitattributes
git commit -m "Add Git LFS tracking"
```

### Problem: Wrong commit message
**Solution:** Amend last commit
```powershell
git commit --amend -m "New commit message"
```

### Problem: Need to undo last commit (keep changes)
```powershell
git reset HEAD~1 --soft
```

---

## 📚 Files in This Project

### Documentation Files (Committed)
- ✅ `PRD.md` - Product Requirements
- ✅ `UI.md` - UI Specifications
- ✅ `style.md` - Design System
- ✅ `TECH_STACK.md` - Technology Stack
- ✅ `COMPONENTS.md` - Component Library
- ✅ `ROADMAP.md` - Implementation Roadmap
- ✅ `API_DESIGN.md` - API Documentation
- ✅ `TIPS.md` - Tips & Tricks
- ✅ `README.md` - Master Documentation
- ✅ `.gitignore` - Git ignore rules
- ✅ `GIT_GUIDE.md` - This file

### Files NOT Committed (In .gitignore)
- ❌ `node_modules/` - Dependencies
- ❌ `.env` - Environment variables
- ❌ `*.log` - Log files
- ❌ `dist/`, `build/` - Build outputs
- ❌ `.vscode/`, `.idea/` - IDE settings

---

## 🎯 Next Steps After Push

1. ✅ Add repository description on GitHub/GitLab
2. ✅ Add topics/tags: `ai`, `video-processing`, `nextjs`, `fastapi`, `typescript`
3. ✅ Enable Issues
4. ✅ Setup branch protection for `main`
5. ✅ Add collaborators (if working with team)
6. ✅ Create first issue/milestone from ROADMAP.md

---

## 📖 Learn More

- [Git Documentation](https://git-scm.com/doc)
- [GitHub Guides](https://guides.github.com/)
- [GitLab Documentation](https://docs.gitlab.com/)
- [Atlassian Git Tutorials](https://www.atlassian.com/git/tutorials)

---

**Happy coding! 🚀**

*If you have any issues, check the Troubleshooting section above.*


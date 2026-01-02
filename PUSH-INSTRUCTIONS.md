# 🚀 Hướng Dẫn Push Code Lên Git (Siêu Đơn Giản)

## ⚡ CÁCH NHANH NHẤT (3 Bước)

### Bước 1: Tạo Repository trên GitHub
1. Vào: **https://github.com/new**
2. Điền tên repository: `viralvideoai` (hoặc tên bạn thích)
3. Chọn **Public** hoặc **Private**
4. **KHÔNG TICK** "Add a README file"
5. Click **"Create repository"**

### Bước 2: Copy Repository URL
Sau khi tạo, bạn sẽ thấy URL dạng:
```
https://github.com/YOUR_USERNAME/viralvideoai.git
```
**→ Copy URL này!**

### Bước 3: Chạy Script Push
**Option A: Double-click file `QUICK-PUSH.bat`**
- Script sẽ hỏi repository URL
- Paste URL vào và Enter
- Done! ✅

**Option B: Dùng PowerShell**
```powershell
# Mở PowerShell MỚI (restart để Git hoạt động)
cd D:\VIBE\khoa3
.\QUICK-PUSH.bat
```

---

## 📋 Chi Tiết Từng Bước (Nếu Script Không Chạy)

### 1. Restart PowerShell
**QUAN TRỌNG:** Đóng PowerShell hiện tại và mở lại

### 2. Khởi tạo Git
```powershell
cd D:\VIBE\khoa3
git init
```

### 3. Cấu hình Git (Lần đầu tiên)
```powershell
git config --global user.name "Your Name"
git config --global user.email "your@email.com"
```

### 4. Add và Commit
```powershell
git add .
git commit -m "Initial commit: Complete ViralVideoAI documentation"
```

### 5. Connect tới Repository
```powershell
# Thay YOUR_REPO_URL bằng URL của bạn
git remote add origin YOUR_REPO_URL
git branch -M main
```

### 6. Push!
```powershell
git push -u origin main
```

---

## 🔑 Authentication (Nếu yêu cầu)

Khi push lần đầu, GitHub sẽ yêu cầu đăng nhập:

### Cách 1: Personal Access Token (Khuyên dùng)
1. Vào: **https://github.com/settings/tokens**
2. Click **"Generate new token (classic)"**
3. Chọn scopes: `repo` (tick vào)
4. Click **"Generate token"**
5. **Copy token** (chỉ hiện 1 lần!)
6. Khi push, dùng token làm password

### Cách 2: GitHub Desktop (Dễ nhất)
1. Download: **https://desktop.github.com/**
2. Cài đặt và đăng nhập
3. File → Add Local Repository → Chọn `D:\VIBE\khoa3`
4. Click **"Publish repository"**
5. Done! ✅

### Cách 3: SSH Key
```powershell
# Tạo SSH key
ssh-keygen -t ed25519 -C "your@email.com"
# Enter, Enter, Enter (để trống passphrase)

# Copy public key
type C:\Users\YOUR_USER\.ssh\id_ed25519.pub | clip

# Vào GitHub: Settings → SSH Keys → New SSH key
# Paste key vào và Save
```

Sau đó dùng SSH URL thay vì HTTPS:
```
git@github.com:YOUR_USERNAME/viralvideoai.git
```

---

## ❌ Troubleshooting

### "Git not recognized"
**Giải pháp:** Restart PowerShell/Terminal

### "Permission denied" hoặc "Authentication failed"
**Giải pháp:** Dùng Personal Access Token hoặc SSH key (xem trên)

### "Repository not found"
**Giải pháp:** Kiểm tra lại URL repository

### "Updates were rejected"
**Giải pháp:**
```powershell
git pull origin main --allow-unrelated-histories
git push -u origin main
```

---

## ✅ Kiểm Tra Push Thành Công

Sau khi push xong:
1. Vào repository URL trên GitHub
2. Refresh trang
3. Bạn sẽ thấy tất cả files đã xuất hiện! 🎉

---

## 📞 Cần Giúp Đỡ?

### Video Hướng Dẫn (YouTube)
- "How to Push to GitHub" - Nhiều video chi tiết

### Documentation
- GitHub Docs: https://docs.github.com/
- Git Docs: https://git-scm.com/doc

---

## 🎯 Sau Khi Push Thành Công

1. ✅ Add description cho repository
2. ✅ Add topics: `ai`, `video-processing`, `nextjs`, `fastapi`
3. ✅ Star repository ⭐
4. ✅ Bắt đầu code theo **ROADMAP.md**!

---

**Good luck! 🚀**

*Nếu vẫn gặp khó khăn, hãy dùng GitHub Desktop - đơn giản nhất!*


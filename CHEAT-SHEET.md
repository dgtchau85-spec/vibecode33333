# 📝 Git Cheat Sheet - Lệnh Cơ Bản

## 🚀 LẦN ĐẦU PUSH (Setup)

```powershell
# Bước 1: Vào folder
cd D:\VIBE\khoa3

# Bước 2: Setup Git
git init
git config --global user.name "Tên Bạn"
git config --global user.email "email@example.com"

# Bước 3: Add & Commit
git add .
git commit -m "Initial commit"

# Bước 4: Connect GitHub
git remote add origin https://github.com/username/repo.git
git branch -M main

# Bước 5: Push
git push -u origin main
```

---

## 📤 CẬP NHẬT CODE (Sau này)

```powershell
# Khi có code mới
git add .
git commit -m "Mô tả thay đổi"
git push
```

---

## 📥 TẢI CODE MỚI TỪ GITHUB

```powershell
git pull
```

---

## 🔍 KIỂM TRA

```powershell
# Xem files đã thay đổi
git status

# Xem lịch sử commit
git log --oneline

# Xem remote URL
git remote -v
```

---

## 🛠️ SỬA LỖI

```powershell
# Xóa remote và thêm lại
git remote remove origin
git remote add origin URL_MỚI

# Undo commit cuối (giữ code)
git reset HEAD~1 --soft

# Xem branch
git branch

# Đổi branch
git checkout tên-branch
```

---

## 🎯 WORKFLOW CƠ BẢN

```
Sửa code ➡️ git add . ➡️ git commit -m "message" ➡️ git push
```

---

## 🔑 LƯU Ý

- ✅ Commit thường xuyên
- ✅ Viết commit message rõ ràng
- ✅ Pull trước khi push (nếu làm nhóm)
- ⚠️ Dùng Token, không phải password

---

## 📱 GITHUB DESKTOP (Không cần lệnh)

Download: https://desktop.github.com/

Workflow:
1. Fetch origin
2. Commit to main
3. Push origin

**➡️ Siêu đơn giản!**


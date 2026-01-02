# ⚡ TÓM TẮT NHANH - 5 Bước Push Code Lên GitHub

> Dành cho người mới muốn push nhanh

---

## 🎯 BƯỚC 1: TẠO REPOSITORY TRÊN GITHUB (3 phút)

### Làm gì:
1. Vào: **https://github.com/new**
2. Tên repository: `viralvideoai`
3. Chọn **Public**
4. **KHÔNG** tick gì hết
5. Click **"Create repository"**
6. **COPY URL** (giống như: `https://github.com/username/viralvideoai.git`)
7. **LƯU URL** vào Notepad

### ✅ Done khi:
- Có URL repository đã copy

---

## 🎯 BƯỚC 2: CÀI GIT (2 phút)

### Làm gì:
1. Mở **PowerShell** (search "PowerShell" trong Windows)
2. Gõ lệnh:
   ```powershell
   winget install --id Git.Git -e --source winget
   ```
3. Đợi cài đặt xong
4. **ĐÓNG và MỞ LẠI PowerShell** (bắt buộc!)

### ✅ Done khi:
- Gõ `git --version` thấy kết quả (không lỗi)

---

## 🎯 BƯỚC 3: MỞ POWERSHELL Ở FOLDER DỰ ÁN (30 giây)

### Làm gì:
Mở PowerShell (Run as Administrator) và gõ:
```powershell
cd D:\VIBE\khoa3
```

### ✅ Done khi:
- Thấy `PS D:\VIBE\khoa3>`

---

## 🎯 BƯỚC 4: CẤU HÌNH GIT (1 phút)

### Làm gì - Copy từng lệnh và paste vào PowerShell:

```powershell
# Khởi tạo Git
git init

# Cấu hình tên (thay "Your Name" bằng tên bạn)
git config --global user.name "Your Name"

# Cấu hình email (thay bằng email của bạn)
git config --global user.email "your@email.com"
```

### ✅ Done khi:
- Tất cả lệnh chạy không lỗi

---

## 🎯 BƯỚC 5: PUSH CODE (2 phút)

### Làm gì - Copy từng lệnh:

```powershell
# 1. Thêm tất cả files
git add .

# 2. Commit
git commit -m "Initial commit"

# 3. Thêm remote (THAY YOUR_URL bằng URL của bạn từ Bước 1)
git remote add origin YOUR_URL

# 4. Push
git branch -M main
git push -u origin main
```

### ⚠️ Nếu hỏi password:
- **KHÔNG** dùng password GitHub!
- Phải tạo **Personal Access Token**:
  1. Vào: https://github.com/settings/tokens
  2. Click "Generate new token (classic)"
  3. Tick: **repo**
  4. Generate và **COPY token**
  5. Dùng token làm password

### ✅ Done khi:
- Thấy dòng: `Branch 'main' set up to track remote branch 'main' from 'origin'.`

---

## 🎊 KIỂM TRA KẾT QUẢ

1. Vào: https://github.com
2. Click vào repository `viralvideoai`
3. Thấy tất cả files ➡️ **THÀNH CÔNG!** 🎉

---

## 🆘 LỖI THƯỜNG GẶP

### "git not recognized"
➡️ Restart PowerShell

### "Authentication failed"
➡️ Dùng Personal Access Token (không phải password)

### "remote origin already exists"
➡️ Chạy: `git remote remove origin` rồi thử lại

---

## 🎯 TOÀN BỘ LỆNH (Copy hết một lần)

**Thay YOUR_NAME, YOUR_EMAIL, YOUR_URL trước khi chạy!**

```powershell
# Di chuyển vào folder
cd D:\VIBE\khoa3

# Khởi tạo và cấu hình
git init
git config --global user.name "YOUR_NAME"
git config --global user.email "YOUR_EMAIL"

# Add, commit, push
git add .
git commit -m "Initial commit: Complete documentation"
git remote add origin YOUR_URL
git branch -M main
git push -u origin main
```

---

## 📖 CHI TIẾT HƠN?

Đọc file: **`HƯỚNG-DẪN-CHO-NGƯỜI-MỚI.md`** (hướng dẫn từng bước siêu chi tiết)

---

## 💡 CÁCH DỄ HƠN: GITHUB DESKTOP

Không thích dùng lệnh? Dùng GitHub Desktop:

1. Download: https://desktop.github.com/
2. Cài đặt và đăng nhập
3. File → Add Local Repository → Chọn `D:\VIBE\khoa3`
4. Click "Publish repository"
5. **Done!** Không cần lệnh gì!

---

**Chúc thành công! 🚀**


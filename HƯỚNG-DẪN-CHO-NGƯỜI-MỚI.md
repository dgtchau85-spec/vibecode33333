# 🎓 Hướng Dẫn Push Code Lên GitHub - Cho Người Mới Hoàn Toàn

> **Đừng lo lắng!** Hướng dẫn này viết cho người CHƯA BIẾT GÌ về Git/GitHub.  
> Làm từng bước, không bỏ sót bước nào!

---

## 📚 MỤC LỤC

1. [Chuẩn bị ban đầu](#bước-1-chuẩn-bị-ban-đầu)
2. [Tạo tài khoản GitHub](#bước-2-tạo-tài-khoản-github)
3. [Tạo Repository](#bước-3-tạo-repository-trên-github)
4. [Cài đặt Git](#bước-4-cài-đặt-git)
5. [Push code lên GitHub](#bước-5-push-code-lên-github)
6. [Kiểm tra kết quả](#bước-6-kiểm-tra-kết-quả)

---

## BƯỚC 1: CHUẨN BỊ BAN ĐẦU

### ✅ Những gì bạn cần:
- ✅ Máy tính Windows (bạn đã có)
- ✅ Kết nối Internet
- ✅ Code của bạn ở folder: `D:\VIBE\khoa3` (đã có)
- ⏳ Thời gian: khoảng 15-20 phút

### 📝 Bạn sẽ học:
- Tạo tài khoản GitHub (nơi lưu code online)
- Tải Git (công cụ quản lý code)
- Push (đẩy) code lên GitHub

**➡️ Sẵn sàng? Bắt đầu thôi!**

---

## BƯỚC 2: TẠO TÀI KHOẢN GITHUB

### 2.1 - Mở trình duyệt
- Mở **Chrome, Edge, hoặc Firefox**
- Vào địa chỉ: **https://github.com**

### 2.2 - Đăng ký tài khoản (nếu chưa có)
1. Click nút **"Sign up"** (góc phải trên)
2. Điền thông tin:
   - **Email:** email của bạn
   - **Password:** mật khẩu (tối thiểu 8 ký tự)
   - **Username:** tên đăng nhập (VD: `john123`)
3. Giải câu đố (verify you're human)
4. Click **"Create account"**
5. Kiểm tra email và nhấn link xác nhận

### 2.3 - Đăng nhập (nếu đã có tài khoản)
1. Click **"Sign in"**
2. Nhập email và password
3. Click **"Sign in"**

**✅ Xong bước 2! Bây giờ bạn đã có tài khoản GitHub.**

---

## BƯỚC 3: TẠO REPOSITORY TRÊN GITHUB

> **Repository** = Nơi lưu trữ code của bạn trên GitHub

### 3.1 - Tạo Repository mới
1. Sau khi đăng nhập, click nút **"+"** (góc phải trên)
2. Chọn **"New repository"**

### 3.2 - Điền thông tin Repository
Bạn sẽ thấy form với các ô:

**Owner:**
- Để nguyên (tên tài khoản của bạn)

**Repository name:** ⭐ QUAN TRỌNG
- Gõ: `viralvideoai`
- (hoặc tên bạn thích, VD: `my-project`)

**Description:** (không bắt buộc)
- Gõ: `AI-powered video content analysis and viral script generation`

**Public hoặc Private:**
- ✅ Chọn **Public** (mọi người thấy được)
- Hoặc **Private** (chỉ bạn thấy)

**⚠️ QUAN TRỌNG - KHÔNG ĐƯỢC TICK:**
- ❌ **KHÔNG** tick "Add a README file"
- ❌ **KHÔNG** tick "Add .gitignore"
- ❌ **KHÔNG** tick "Choose a license"
- ➡️ Để tất cả trống!

### 3.3 - Tạo Repository
1. Click nút **"Create repository"** (màu xanh, ở dưới)
2. Bạn sẽ thấy màn hình mới với nhiều lệnh

### 3.4 - Copy Repository URL ⭐ CỰC KỲ QUAN TRỌNG
Bạn sẽ thấy một dòng giống như:
```
https://github.com/your-username/viralvideoai.git
```

**LÀM NHƯ SAU:**
1. Tìm ô có chữ "HTTPS" (phía trên)
2. Bên cạnh có URL dài (giống như trên)
3. Click icon **Copy** (2 hình vuông chồng lên nhau)
4. **LƯU VÀO NOTEPAD** để dùng sau:
   - Mở Notepad (search "Notepad" trong Windows)
   - Paste (Ctrl+V) URL vào
   - Để đó, đừng đóng

**Ví dụ URL:**
```
https://github.com/john123/viralvideoai.git
```
(Của bạn sẽ khác, có tên username của bạn)

**✅ Xong bước 3! Repository đã sẵn sàng nhận code.**

---

## BƯỚC 4: CÀI ĐẶT GIT

> **Git** = Công cụ để đẩy code từ máy lên GitHub

### 4.1 - Kiểm tra Git đã cài chưa

1. **Mở PowerShell:**
   - Nhấn phím **Windows** (phím có logo Windows)
   - Gõ: `powershell`
   - Click **"Windows PowerShell"**

2. **Kiểm tra Git:**
   - Trong PowerShell, gõ:
   ```powershell
   git --version
   ```
   - Nhấn **Enter**

3. **Xem kết quả:**
   - **NẾU thấy:** `git version 2.xx.x` ➡️ Git đã cài, nhảy sang [BƯỚC 5](#bước-5-push-code-lên-github)
   - **NẾU thấy:** `git: The term 'git' is not recognized...` ➡️ Làm tiếp bước 4.2

### 4.2 - Cài đặt Git (nếu chưa có)

**Cách 1: Dùng lệnh (Nhanh - 2 phút)**

Trong PowerShell vừa mở, gõ:
```powershell
winget install --id Git.Git -e --source winget
```
Nhấn **Enter** và đợi 2-3 phút

**Cách 2: Download thủ công (Nếu Cách 1 không được)**

1. Vào: https://git-scm.com/download/win
2. Download sẽ tự động bắt đầu
3. Mở file vừa tải về (VD: `Git-2.xx.x-64-bit.exe`)
4. Nhấn **Next** → **Next** → **Install** (cứ Next hết, không cần đổi gì)
5. Đợi cài đặt xong
6. Nhấn **Finish**

### 4.3 - Restart PowerShell ⚠️ BẮT BUỘC

Sau khi cài Git:
1. **Đóng** PowerShell cũ (click X)
2. **Mở PowerShell mới:**
   - Nhấn phím **Windows**
   - Gõ: `powershell`
   - **Click phải** vào "Windows PowerShell"
   - Chọn **"Run as administrator"** (Chạy với quyền admin)
   - Click **Yes** nếu hỏi

3. **Kiểm tra lại:**
   ```powershell
   git --version
   ```
   - Phải thấy: `git version 2.xx.x`
   - Nếu vẫn lỗi, restart máy tính và thử lại

**✅ Xong bước 4! Git đã sẵn sàng.**

---

## BƯỚC 5: PUSH CODE LÊN GITHUB

> Bước này sẽ đẩy code từ máy bạn lên GitHub

### 5.1 - Mở PowerShell ở folder dự án

**Cách 1: Từ PowerShell đã mở**
```powershell
cd D:\VIBE\khoa3
```
Nhấn **Enter**

**Cách 2: Mở trực tiếp từ folder**
1. Mở File Explorer
2. Đi đến folder: `D:\VIBE\khoa3`
3. Trong thanh địa chỉ (phía trên), gõ: `powershell`
4. Nhấn **Enter**

**Kiểm tra:**
- PowerShell phải hiện: `PS D:\VIBE\khoa3>`
- Nếu đúng ➡️ OK!

### 5.2 - Khởi tạo Git Repository

**Gõ lệnh:**
```powershell
git init
```
Nhấn **Enter**

**Thấy gì:**
- `Initialized empty Git repository in D:/VIBE/khoa3/.git/`
- ➡️ OK!

### 5.3 - Cấu hình thông tin của bạn

Git cần biết bạn là ai. Gõ 2 lệnh sau (thay thông tin của bạn):

**Lệnh 1 - Tên của bạn:**
```powershell
git config --global user.name "Tên Bạn"
```
Ví dụ:
```powershell
git config --global user.name "Nguyen Van A"
```
Nhấn **Enter**

**Lệnh 2 - Email của bạn:**
```powershell
git config --global user.email "email@example.com"
```
Ví dụ:
```powershell
git config --global user.email "nguyenvana@gmail.com"
```
Nhấn **Enter**

### 5.4 - Thêm tất cả files vào Git

**Gõ lệnh:**
```powershell
git add .
```
(Có dấu chấm `.` ở cuối)
Nhấn **Enter**

**Thấy gì:**
- PowerShell không báo gì ➡️ OK! (Không có tin tức là tin tốt)

### 5.5 - Tạo Commit (lưu snapshot)

**Gõ lệnh:**
```powershell
git commit -m "Initial commit: Complete documentation"
```
Nhấn **Enter**

**Thấy gì:**
- Nhiều dòng hiện ra với số file, insertions
- VD: `16 files changed, 5000 insertions(+)`
- ➡️ OK!

### 5.6 - Kết nối với GitHub Repository

**Lấy URL từ Notepad** (bước 3.4 - bạn đã lưu)

**Gõ lệnh:** (thay YOUR_URL bằng URL của bạn)
```powershell
git remote add origin YOUR_URL
```

**Ví dụ thực tế:**
```powershell
git remote add origin https://github.com/john123/viralvideoai.git
```
Nhấn **Enter**

**Thấy gì:**
- Không báo gì ➡️ OK!

### 5.7 - Đổi tên branch thành main

**Gõ lệnh:**
```powershell
git branch -M main
```
Nhấn **Enter**

### 5.8 - PUSH CODE LÊN GITHUB! 🚀

**Gõ lệnh:**
```powershell
git push -u origin main
```
Nhấn **Enter**

**⚠️ LƯU Ý: Lúc này sẽ hỏi đăng nhập!**

---

### 5.9 - Xử lý đăng nhập GitHub

**TH1: Hiện cửa sổ đăng nhập (tốt nhất)**
- Cửa sổ popup hiện ra
- Nhập username và password GitHub
- Click "Sign in"
- ➡️ Xong! Code sẽ tự động push

**TH2: Hỏi username và password trong PowerShell**

Sẽ hiện:
```
Username for 'https://github.com':
```

1. **Gõ username GitHub của bạn**, Enter
2. Sau đó hỏi:
```
Password for 'https://john123@github.com':
```

**⚠️ ĐẶC BIỆT QUAN TRỌNG:**
- GitHub **KHÔNG** dùng password thường nữa
- Phải dùng **Personal Access Token**
- Làm theo hướng dẫn dưới:

---

### 5.10 - Tạo Personal Access Token (nếu cần)

**Bước A: Tạo Token**

1. Mở trình duyệt
2. Vào: https://github.com/settings/tokens
3. Click **"Generate new token"** → **"Generate new token (classic)"**
4. Điền:
   - **Note:** `ViralVideoAI Push`
   - **Expiration:** `90 days`
   - **Select scopes:** ✅ Tick **`repo`** (tick hộp đầu tiên)
5. Kéo xuống dưới, click **"Generate token"**
6. **⚠️ COPY TOKEN NGAY!** (chỉ hiện 1 lần duy nhất!)
   - Token dạng: `ghp_xxxxxxxxxxxxxxxxxxxx`
   - Copy và lưu vào Notepad

**Bước B: Dùng Token**

Quay lại PowerShell:
1. Ở dòng `Password:`, **PASTE TOKEN** (không phải password GitHub!)
2. Nhấn **Enter**
3. Đợi một chút...

**Thấy gì:**
```
Enumerating objects: 20, done.
Counting objects: 100% (20/20), done.
Delta compression using up to 8 threads
Compressing objects: 100% (18/18), done.
Writing objects: 100% (20/20), 50.00 KiB | 5.00 MiB/s, done.
Total 20 (delta 2), reused 0 (delta 0)
To https://github.com/john123/viralvideoai.git
 * [new branch]      main -> main
Branch 'main' set up to track remote branch 'main' from 'origin'.
```

**➡️ Thấy như trên = THÀNH CÔNG! 🎉**

**✅ Xong bước 5! Code đã lên GitHub!**

---

## BƯỚC 6: KIỂM TRA KẾT QUẢ

### 6.1 - Xem code trên GitHub

1. Mở trình duyệt
2. Vào repository của bạn:
   - Vào https://github.com
   - Click vào repository `viralvideoai` (hoặc tên bạn đặt)

3. **Bạn sẽ thấy:**
   - ✅ Tất cả files của bạn!
   - ✅ README.md
   - ✅ PRD.md
   - ✅ UI.md
   - ✅ style.md
   - ✅ TECH_STACK.md
   - ✅ Và nhiều files khác...

### 6.2 - Click vào file để xem

- Click vào bất kỳ file nào (VD: `README.md`)
- Bạn sẽ thấy nội dung file hiện ra đẹp đẹp
- ➡️ Code của bạn đã online! 🎉

**✅ HOÀN THÀNH! Bạn đã push code thành công!**

---

## 🎊 CHÚC MỪNG!

Bạn vừa học được:
- ✅ Tạo tài khoản GitHub
- ✅ Tạo repository
- ✅ Cài đặt Git
- ✅ Push code lên GitHub
- ✅ Quản lý code online

---

## 📖 CÁC LỆNH THƯỜNG DÙNG (Lưu lại)

### Khi có thay đổi code (sau này):

```powershell
# 1. Di chuyển vào folder
cd D:\VIBE\khoa3

# 2. Xem files đã thay đổi
git status

# 3. Thêm files đã thay đổi
git add .

# 4. Commit với message
git commit -m "Mô tả thay đổi của bạn"

# 5. Push lên GitHub
git push
```

### Kiểm tra trạng thái:
```powershell
git status
```

### Xem lịch sử commit:
```powershell
git log --oneline
```

### Tải code mới nhất từ GitHub về:
```powershell
git pull
```

---

## 🆘 XỬ LÝ LỖI THƯỜNG GẶP

### ❌ Lỗi: "git: command not found"
**Nguyên nhân:** Git chưa cài hoặc chưa restart PowerShell
**Giải pháp:**
1. Đóng PowerShell
2. Mở PowerShell mới
3. Thử lại

### ❌ Lỗi: "Authentication failed"
**Nguyên nhân:** Dùng password thay vì token
**Giải pháp:** 
- Tạo Personal Access Token (xem bước 5.10)
- Dùng token làm password

### ❌ Lỗi: "Permission denied"
**Nguyên nhân:** Không có quyền admin
**Giải pháp:**
1. Mở PowerShell as Administrator
2. Chạy lại các lệnh

### ❌ Lỗi: "remote origin already exists"
**Giải pháp:**
```powershell
git remote remove origin
git remote add origin YOUR_URL
```

### ❌ Lỗi: "Updates were rejected"
**Giải pháp:**
```powershell
git pull origin main --allow-unrelated-histories
git push -u origin main
```

---

## 🎯 CÁCH KHÁC DỄ HƠN: GITHUB DESKTOP

Nếu bạn thấy dùng lệnh khó, dùng **GitHub Desktop** (có giao diện):

### Cài đặt:
1. Vào: https://desktop.github.com/
2. Download và cài đặt
3. Đăng nhập GitHub

### Sử dụng:
1. **File → Add Local Repository**
2. Chọn folder: `D:\VIBE\khoa3`
3. Click **"Publish repository"**
4. Chọn Public/Private
5. Click **"Publish"**
6. **Xong!** Không cần lệnh!

---

## 📚 HỌC THÊM

### Video hướng dẫn (YouTube):
- Search: "Git for beginners"
- Search: "How to push to GitHub"
- Search: "GitHub Desktop tutorial"

### Tài liệu:
- Git: https://git-scm.com/doc
- GitHub: https://docs.github.com/

---

## 💡 LỜI KHUYÊN

1. **Commit thường xuyên:** Mỗi khi làm xong 1 tính năng
2. **Viết commit message rõ ràng:** "Add login feature" thay vì "update"
3. **Push hàng ngày:** Để code được backup online
4. **Đừng sợ sai:** Git cho phép quay lại phiên bản cũ

---

## ✅ CHECKLIST - BẠN ĐÃ XONG CHƯA?

- [ ] Tạo tài khoản GitHub
- [ ] Tạo repository
- [ ] Cài Git
- [ ] Cấu hình Git (user.name, user.email)
- [ ] Chạy `git init`
- [ ] Chạy `git add .`
- [ ] Chạy `git commit`
- [ ] Chạy `git remote add origin`
- [ ] Chạy `git push`
- [ ] Thấy code trên GitHub

**Nếu tất cả đã tick ✅ = BẠN ĐÃ THÀNH CÔNG! 🎉**

---

**Chúc bạn thành công! 🚀**

*Nếu có thắc mắc, hãy đọc lại từng bước thật kỹ. Làm chậm, không sai!*


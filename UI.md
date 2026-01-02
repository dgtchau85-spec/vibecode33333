# UI Requirements - ViralVideoAI

## 1. Giao diện Dashboard
- **Thiết kế:** Hiện đại, thẩm mỹ cao
- **Theme:** Dark mode
- **Style:** Glassmorphism
- **Background:** #0A0A0F (Navy đen) với subtle gradient overlay
- **Card Background:** rgba(20, 20, 30, 0.6) với backdrop-filter: blur(20px)
- **Border:** 1px solid rgba(255, 255, 255, 0.1)
- **Border Radius:** 20px cho cards chính
- **Shadow:** 0 8px 32px rgba(0, 0, 0, 0.3)

## 2. Tính năng giao diện

### 2.1. Đầu vào (Input UI)

#### 2.1.1. Tải từ URL
- **Ô nhập liệu (Input field)** để dán link video
  - Background: rgba(30, 30, 45, 0.6)
  - Border: 1px solid rgba(255, 255, 255, 0.1)
  - Border Radius: 12px
  - Padding: 14px 16px
  - Font Size: 16px
  - Placeholder: "Dán link YouTube, TikTok, Facebook, Instagram..." (#9CA3AF)
  - Focus: Border #6366F1 với glow effect
  - Backdrop Filter: blur(10px)
- **Hỗ trợ các nền tảng:**
  - YouTube (icon màu đỏ)
  - TikTok (icon màu đen/trắng)
  - Facebook (icon màu xanh)
  - Instagram Reels (icon gradient)
  - Hiển thị icon nền tảng khi phát hiện URL
- **Nút "Phân tích"**
  - Style: Primary Button
  - Background: linear-gradient(135deg, #6366F1, #8B5CF6)
  - Padding: 12px 24px
  - Border Radius: 12px
  - Font Weight: 600
  - Shadow: 0 4px 20px rgba(99, 102, 241, 0.4)
  - Hover: Scale 1.02 + shadow tăng

#### 2.1.2. Tải lên File (Upload)
- **Khu vực kéo thả (Drag & Drop zone)**
  - Background: rgba(99, 102, 241, 0.05)
  - Border: 2px dashed rgba(99, 102, 241, 0.3)
  - Border Radius: 16px
  - Padding: 48px 24px
  - Min Height: 200px
  - Icon: Upload cloud icon (32px, #6366F1)
  - Text: "Kéo thả file vào đây hoặc click để chọn" (#D1D5DB)
  - Active State: Background rgba(99, 102, 241, 0.1), border solid #6366F1, scale 1.02
- **Hỗ trợ định dạng video:**
  - mp4, mov, avi
  - Icon video với badge định dạng
- **Hỗ trợ định dạng audio:**
  - mp3, wav
  - Icon audio với badge định dạng
- **Hiển thị giới hạn dung lượng**
  - Text: "Tối đa 500MB" 
  - Font Size: 14px
  - Color: #9CA3AF
  - Position: Dưới drop zone
- **Thanh tiến trình (Progress bar)**
  - Height: 8px
  - Border Radius: 8px
  - Track: rgba(255, 255, 255, 0.1)
  - Fill: linear-gradient(90deg, #6366F1, #8B5CF6)
  - Animation: Smooth transition 0.3s
  - Show percentage: Font 14px, #D1D5DB

### 2.2. Hiển thị kết quả phân tích

#### 2.2.1. Xem video & văn bản
- **Layout:** Split view (video bên trái, transcript bên phải)
- **Video Player**
  - Background: #000000
  - Border Radius: 16px
  - Controls: Custom controls với glassmorphism
  - Aspect Ratio: 16:9 hoặc 9:16 (tùy video)
  - Shadow: 0 8px 32px rgba(0, 0, 0, 0.4)
- **Transcript Panel**
  - Background: rgba(20, 20, 30, 0.6)
  - Border: 1px solid rgba(255, 255, 255, 0.1)
  - Border Radius: 16px
  - Padding: 24px
  - Max Height: Match video height
  - Overflow: Auto scroll với custom scrollbar
- **Transcript Text**
  - Font Size: 16px
  - Line Height: 1.8
  - Color: #D1D5DB
  - Timestamp: #6366F1, clickable, hover underline
  - Active timestamp: Background rgba(99, 102, 241, 0.2), padding 4px 8px, border-radius 6px
  - Hover effect: Background rgba(255, 255, 255, 0.05)

#### 2.2.2. Deep Analysis Display
- **Section Layout**
  - Grid layout 2 columns trên desktop, 1 column trên mobile
  - Gap: 24px giữa các cards
- **Summary Card (Tóm tắt)**
  - Glassmorphism card với icon ✨
  - Heading: "Tóm tắt nội dung" (H3, 24px, #F9FAFB)
  - Content: Paragraph (16px, #D1D5DB, line-height 1.6)
  - Background gradient: subtle purple/indigo tint
- **Cấu trúc video Card**
  - Three sections với dividers
  - **Hook (Mở đầu)**
    - Icon: 🎣 (32px)
    - Label: "Hook" (Font 14px, #6366F1, uppercase, font-weight 600)
    - Timestamp: Badge với background rgba(99, 102, 241, 0.2)
    - Description: 16px, #D1D5DB
  - **Body (Thân)**
    - Icon: 📝
    - Label: "Body" (Font 14px, #10B981)
    - Similar styling
  - **Call to Action**
    - Icon: 📢
    - Label: "CTA" (Font 14px, #F59E0B)
    - Similar styling
- **Tone & Mood Card**
  - Icon: 🎭
  - Display tags với color coding:
    - Energetic: Badge #10B981
    - Professional: Badge #3B82F6
    - Casual: Badge #F59E0B
    - Inspiring: Badge #8B5CF6
  - Badge style: Padding 6px 12px, border-radius 8px, font 14px
- **Retention Points Card**
  - Icon: 🔥
  - List với timeline visual
  - Each point: 
    - Timestamp badge (left)
    - Description (right)
    - Connector line giữa các points
    - Hover: Highlight với glow effect

#### 2.2.3. Viral Script Generation Display
- **Layout:** Tabs hoặc Accordion để hiển thị 3-5 biến thể
- **Tabs Component**
  - Background: rgba(255, 255, 255, 0.05)
  - Border Radius: 12px
  - Padding: 4px
  - Tab inactive: Text #9CA3AF, padding 10px 20px
  - Tab active: Background rgba(99, 102, 241, 0.2), Text #F9FAFB, border #6366F1
- **Script Variant Cards**
  - **Kịch bản tranh luận** 🥊
    - Badge: "Tranh luận" (#EF4444)
  - **Kịch bản giáo dục** 📚
    - Badge: "Giáo dục" (#3B82F6)
  - **Kịch bản kể chuyện** 📖
    - Badge: "Kể chuyện" (#8B5CF6)
  - **Các biến thể khác** ✨
    - Badge colors: #10B981, #F59E0B
- **Script Content Display**
  - Card với glassmorphism
  - Font: 16px, line-height 1.8
  - Monospace cho script format
  - Color: #F9FAFB
  - Numbered sections: Color #6366F1
- **Đề xuất Headline Section**
  - Icon: 💡
  - Container: Bordered card với accent glow
  - Font Size: 20px
  - Font Weight: 600
  - Color: #F9FAFB
  - Multiple options: Radio buttons hoặc clickable cards
  - Selected state: Border #6366F1, background rgba(99, 102, 241, 0.1)
- **Đề xuất Caption Section**
  - Icon: ✍️
  - Text area style display
  - Font: 16px, #D1D5DB
  - Background: rgba(30, 30, 45, 0.6)
  - Border Radius: 12px
  - Padding: 16px
  - Character count: Display ở bottom right
- **Visual Cues (Gợi ý phân cảnh)**
  - Icon: 🎬
  - Timeline/Storyboard layout
  - Each scene card:
    - Thumbnail placeholder (16:9)
    - Scene number badge (top-left)
    - Duration badge (bottom-right)
    - Description text (#D1D5DB, 14px)
    - Border: rgba(255, 255, 255, 0.1)
    - Hover: Border glow, translateY(-2px)

### 2.3. Trình chỉnh sửa
- **Text Editor Component**
  - Rich text editor với toolbar
  - Background: rgba(15, 15, 25, 0.8)
  - Border: 1px solid rgba(255, 255, 255, 0.15)
  - Border Radius: 16px
  - Padding: 24px
  - Min Height: 400px
  - Font: 16px, line-height 1.8
  - Color: #F9FAFB
- **Toolbar**
  - Position: Sticky top
  - Background: rgba(20, 20, 30, 0.95)
  - Backdrop-filter: blur(10px)
  - Border Bottom: 1px solid rgba(255, 255, 255, 0.1)
  - Padding: 12px 16px
  - Border Radius: 16px 16px 0 0
- **Toolbar Buttons**
  - Icon buttons 36px x 36px
  - Border Radius: 8px
  - Background: transparent
  - Hover: rgba(255, 255, 255, 0.1)
  - Active: rgba(99, 102, 241, 0.2), border #6366F1
  - Icons: Bold, Italic, Underline, List, Ordered List, Link
  - Icon color: #D1D5DB
  - Separator: 1px solid rgba(255, 255, 255, 0.1)
- **Editing Features**
  - Live character/word count (bottom right)
  - Auto-save indicator (top right)
  - Undo/Redo buttons
  - Format painter
  - Syntax highlighting cho script format

### 2.4. Chức năng xuất dữ liệu
- **Button Group Layout**
  - Display: Flex row
  - Gap: 12px
  - Position: Top right của content section
- **Nút "Copy"**
  - Style: Secondary button
  - Icon: 📋 (Copy icon)
  - Text: "Copy"
  - Background: rgba(255, 255, 255, 0.1)
  - Border: 1px solid rgba(255, 255, 255, 0.2)
  - Padding: 10px 20px
  - Border Radius: 12px
  - Hover: Background rgba(255, 255, 255, 0.15)
  - Success state (after copy): 
    - Icon: ✓ (Check icon)
    - Text: "Copied!"
    - Background: rgba(16, 185, 129, 0.2)
    - Border: 1px solid #10B981
    - Duration: 2 seconds
- **Nút "Export"**
  - Style: Secondary button với dropdown
  - Icon: ⬇️ (Download icon)
  - Text: "Export"
  - Similar styling to Copy button
  - Dropdown menu on click:
    - Background: rgba(20, 20, 30, 0.95)
    - Border: 1px solid rgba(255, 255, 255, 0.15)
    - Border Radius: 12px
    - Backdrop-filter: blur(20px)
    - Shadow: 0 8px 32px rgba(0, 0, 0, 0.4)
    - Padding: 8px
- **Export Options**
  - **PDF**
    - Icon: 📄
    - Text: "Export as PDF"
    - Hover: Background rgba(255, 255, 255, 0.1)
  - **Markdown**
    - Icon: 📝
    - Text: "Export as Markdown"
    - Hover: Background rgba(255, 255, 255, 0.1)
  - Menu item styling:
    - Padding: 12px 16px
    - Border Radius: 8px
    - Font Size: 15px
    - Color: #D1D5DB
    - Transition: all 0.2s ease

## 3. Yêu cầu thẩm mỹ
- **Thiết kế UI/UX mượt mà**
  - Tất cả transitions: 200ms ease
  - Hover effects: Scale, glow, translateY
  - Loading states: Shimmer animation
  - Smooth scrolling với custom scrollbar
- **Tạo cảm hứng sáng tạo**
  - Gradient accents ở key areas
  - Subtle animations khi load content
  - Micro-interactions (button clicks, hovers)
  - Glassmorphism tạo depth và layers
  - Color coding cho các sections khác nhau
- **Accessibility**
  - Focus states rõ ràng (2px solid #6366F1, offset 2px)
  - Contrast ratio tối thiểu 4.5:1
  - Keyboard navigation support
  - Screen reader friendly
- **Performance**
  - Lazy load images và videos
  - Optimize animations (GPU acceleration)
  - Debounce input events
  - Virtual scrolling cho long lists

## 4. Công nghệ UI/UX

### Frontend Framework
- **Framework:** Next.js (React) hoặc Vite
- **Language:** TypeScript
- **State Management:** Zustand hoặc React Context

### Styling
- **CSS Framework:** Tailwind CSS (cho giao diện đẹp, viral)
- **CSS-in-JS:** (Optional) Styled Components
- **Preprocessor:** PostCSS
- **Custom properties:**
  ```css
  --color-bg-primary: #0A0A0F;
  --color-accent: #6366F1;
  --blur-glass: blur(20px);
  --radius-card: 20px;
  --transition-smooth: 200ms ease;
  ```

### Components & Animation
- **UI Components:** Shadcn/UI (customized với glassmorphism)
- **Animation:** Framer Motion cho animations
  - Page transitions
  - Card entrance animations (slideUp, fadeIn)
  - Hover interactions
  - Loading skeletons
- **Icons:** Lucide Icons hoặc Heroicons
  - Size: 20-24px cho UI elements
  - Stroke width: 2px
  - Color: #D1D5DB default

### Additional Libraries
- **Video Player:** Video.js hoặc Plyr (custom styled)
- **Text Editor:** Tiptap hoặc Lexical
- **Drag & Drop:** React Dropzone
- **Toasts/Notifications:** Sonner hoặc React Hot Toast
- **Modal/Dialog:** Radix UI Dialog (styled)
- **Scroll:** React Scroll hoặc Framer Motion scroll animations


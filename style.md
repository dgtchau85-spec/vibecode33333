# Style Guide - ViralVideoAI

## 🎨 Design Philosophy
Giao diện hiện đại, sang trọng với Dark Mode và Glassmorphism, tạo cảm giác chuyên nghiệp nhưng vẫn dễ tiếp cận. Lấy cảm hứng từ các ứng dụng AI hàng đầu như Runway, Descript, và Notion.

---

## 1. Color Palette

### Primary Colors (Dark Mode)
```
Background Colors:
- Primary Background:   #0A0A0F (Nền chính - Navy đen)
- Secondary Background: #12121A (Nền phụ)
- Card Background:      rgba(20, 20, 30, 0.6) (Với blur cho glassmorphism)
- Elevated Surface:     rgba(30, 30, 45, 0.8)

Accent Colors:
- Primary Accent:   #6366F1 (Indigo - Cho CTA buttons)
- Primary Hover:    #818CF8 (Indigo sáng)
- Secondary Accent: #8B5CF6 (Purple - Cho highlights)
- Success:          #10B981 (Green)
- Warning:          #F59E0B (Amber)
- Error:            #EF4444 (Red)
- Info:             #3B82F6 (Blue)

Gradient Colors:
- Primary Gradient: linear-gradient(135deg, #6366F1 0%, #8B5CF6 100%)
- Subtle Gradient:  linear-gradient(180deg, rgba(99, 102, 241, 0.1) 0%, rgba(139, 92, 246, 0.1) 100%)
```

### Text Colors
```
- Primary Text:     #F9FAFB (Trắng gần như thuần)
- Secondary Text:   #D1D5DB (Xám sáng)
- Muted Text:       #9CA3AF (Xám trung bình)
- Disabled Text:    #6B7280 (Xám tối)
```

### Border & Divider
```
- Border:           rgba(255, 255, 255, 0.1)
- Border Hover:     rgba(255, 255, 255, 0.2)
- Divider:          rgba(255, 255, 255, 0.08)
```

---

## 2. Typography

### Font Family
```
Primary Font: 'Inter', 'SF Pro Display', -apple-system, system-ui, sans-serif
Monospace Font: 'Fira Code', 'JetBrains Mono', 'Courier New', monospace
Vietnamese Support: 'Inter', 'Be Vietnam Pro', sans-serif
```

### Font Sizes & Weights
```
Display (Hero):
- Size: 56px / 3.5rem
- Weight: 700 (Bold)
- Line Height: 1.1

Heading 1:
- Size: 40px / 2.5rem
- Weight: 700 (Bold)
- Line Height: 1.2

Heading 2:
- Size: 32px / 2rem
- Weight: 600 (Semi-bold)
- Line Height: 1.3

Heading 3:
- Size: 24px / 1.5rem
- Weight: 600 (Semi-bold)
- Line Height: 1.4

Heading 4:
- Size: 20px / 1.25rem
- Weight: 600 (Semi-bold)
- Line Height: 1.4

Body Large:
- Size: 18px / 1.125rem
- Weight: 400 (Regular)
- Line Height: 1.6

Body:
- Size: 16px / 1rem
- Weight: 400 (Regular)
- Line Height: 1.6

Body Small:
- Size: 14px / 0.875rem
- Weight: 400 (Regular)
- Line Height: 1.5

Caption:
- Size: 12px / 0.75rem
- Weight: 500 (Medium)
- Line Height: 1.4
```

---

## 3. Spacing System

### Base Unit: 8px (0.5rem)
```
xs:   4px  (0.25rem)
sm:   8px  (0.5rem)
md:   16px (1rem)
lg:   24px (1.5rem)
xl:   32px (2rem)
2xl:  48px (3rem)
3xl:  64px (4rem)
4xl:  96px (6rem)
```

### Layout Spacing
```
Container Max Width: 1440px
Content Max Width:   1200px
Sidebar Width:       280px
Padding (Mobile):    16px
Padding (Desktop):   32px
Gap Between Cards:   24px
```

---

## 4. UI Components

### 4.1. Buttons

#### Primary Button
```
Background: linear-gradient(135deg, #6366F1, #8B5CF6)
Text: #FFFFFF
Padding: 12px 24px
Border Radius: 12px
Font Weight: 600
Font Size: 16px
Shadow: 0 4px 20px rgba(99, 102, 241, 0.4)
Hover: Scale 1.02, Shadow 0 6px 24px rgba(99, 102, 241, 0.5)
Transition: all 0.2s ease
```

#### Secondary Button
```
Background: rgba(255, 255, 255, 0.1)
Border: 1px solid rgba(255, 255, 255, 0.2)
Text: #F9FAFB
Padding: 12px 24px
Border Radius: 12px
Backdrop Filter: blur(10px)
Hover: Background rgba(255, 255, 255, 0.15)
```

#### Ghost Button
```
Background: transparent
Text: #D1D5DB
Padding: 12px 24px
Border Radius: 12px
Hover: Background rgba(255, 255, 255, 0.05)
```

#### Icon Button
```
Size: 40px x 40px
Border Radius: 10px
Background: rgba(255, 255, 255, 0.05)
Icon Color: #D1D5DB
Hover: Background rgba(255, 255, 255, 0.1)
```

### 4.2. Input Fields

```
Background: rgba(30, 30, 45, 0.6)
Border: 1px solid rgba(255, 255, 255, 0.1)
Border Radius: 12px
Padding: 14px 16px
Text Color: #F9FAFB
Placeholder Color: #9CA3AF
Font Size: 16px
Backdrop Filter: blur(10px)

Focus State:
- Border: 1px solid #6366F1
- Shadow: 0 0 0 3px rgba(99, 102, 241, 0.1)

Error State:
- Border: 1px solid #EF4444
- Shadow: 0 0 0 3px rgba(239, 68, 68, 0.1)
```

### 4.3. Cards (Glassmorphism)

```
Background: rgba(20, 20, 30, 0.6)
Border: 1px solid rgba(255, 255, 255, 0.1)
Border Radius: 20px
Padding: 24px
Backdrop Filter: blur(20px) saturate(180%)
Box Shadow: 0 8px 32px rgba(0, 0, 0, 0.3)

Hover State:
- Border: 1px solid rgba(255, 255, 255, 0.2)
- Transform: translateY(-2px)
- Shadow: 0 12px 40px rgba(0, 0, 0, 0.4)
```

### 4.4. Modal/Dialog

```
Background: rgba(15, 15, 25, 0.95)
Border: 1px solid rgba(255, 255, 255, 0.15)
Border Radius: 24px
Padding: 32px
Backdrop Filter: blur(30px)
Max Width: 640px
Shadow: 0 20px 60px rgba(0, 0, 0, 0.5)

Overlay:
- Background: rgba(0, 0, 0, 0.6)
- Backdrop Filter: blur(8px)
```

### 4.5. Drag & Drop Zone

```
Background: rgba(99, 102, 241, 0.05)
Border: 2px dashed rgba(99, 102, 241, 0.3)
Border Radius: 16px
Padding: 48px 24px
Text Color: #D1D5DB

Active State:
- Background: rgba(99, 102, 241, 0.1)
- Border: 2px dashed #6366F1
- Scale: 1.02
```

### 4.6. Progress Bar

```
Track Background: rgba(255, 255, 255, 0.1)
Fill Background: linear-gradient(90deg, #6366F1, #8B5CF6)
Height: 8px
Border Radius: 8px
Animation: Smooth transition 0.3s ease
```

### 4.7. Toggle Switch

```
Width: 48px
Height: 28px
Border Radius: 14px
Background (Off): rgba(255, 255, 255, 0.1)
Background (On): linear-gradient(135deg, #6366F1, #8B5CF6)
Knob Size: 22px
Knob Color: #FFFFFF
```

### 4.8. Tabs

```
Background: rgba(255, 255, 255, 0.05)
Border Radius: 12px
Padding: 4px

Tab (Inactive):
- Text Color: #9CA3AF
- Padding: 10px 20px
- Border Radius: 10px

Tab (Active):
- Background: rgba(99, 102, 241, 0.2)
- Text Color: #F9FAFB
- Border: 1px solid rgba(99, 102, 241, 0.4)
- Font Weight: 600
```

---

## 5. Effects & Shadows

### Glassmorphism Effect
```css
backdrop-filter: blur(20px) saturate(180%);
background: rgba(20, 20, 30, 0.6);
border: 1px solid rgba(255, 255, 255, 0.1);
```

### Shadows
```
Small:    0 2px 8px rgba(0, 0, 0, 0.2)
Medium:   0 4px 16px rgba(0, 0, 0, 0.3)
Large:    0 8px 32px rgba(0, 0, 0, 0.4)
XLarge:   0 20px 60px rgba(0, 0, 0, 0.5)

Glow (Accent):
- 0 4px 20px rgba(99, 102, 241, 0.4)
- 0 0 40px rgba(99, 102, 241, 0.2)
```

### Gradients
```css
/* Primary Gradient */
background: linear-gradient(135deg, #6366F1 0%, #8B5CF6 100%);

/* Subtle Background */
background: linear-gradient(180deg, 
  rgba(99, 102, 241, 0.1) 0%, 
  rgba(139, 92, 246, 0.05) 50%,
  transparent 100%);

/* Mesh Gradient (Hero) */
background: radial-gradient(at 20% 30%, rgba(99, 102, 241, 0.3) 0px, transparent 50%),
            radial-gradient(at 80% 70%, rgba(139, 92, 246, 0.3) 0px, transparent 50%);
```

---

## 6. Icons

### Icon System
```
Library: Lucide Icons / Heroicons
Stroke Width: 2px
Sizes:
- Small:  16px
- Medium: 20px
- Large:  24px
- XLarge: 32px

Colors:
- Default: #D1D5DB
- Muted:   #9CA3AF
- Accent:  #6366F1
```

### Icon Usage
- Nút hành động: 20px
- Navigation: 24px
- Decorative (Hero): 32-48px
- Inline với text: 16-18px

---

## 7. Animations & Transitions

### Transition Timing
```
Fast:     150ms ease
Default:  200ms ease
Slow:     300ms ease
Smooth:   cubic-bezier(0.4, 0, 0.2, 1)
Spring:   cubic-bezier(0.68, -0.55, 0.265, 1.55)
```

### Common Animations

#### Fade In
```css
@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}
```

#### Slide Up
```css
@keyframes slideUp {
  from { 
    opacity: 0;
    transform: translateY(20px);
  }
  to { 
    opacity: 1;
    transform: translateY(0);
  }
}
```

#### Scale In
```css
@keyframes scaleIn {
  from { 
    opacity: 0;
    transform: scale(0.95);
  }
  to { 
    opacity: 1;
    transform: scale(1);
  }
}
```

#### Shimmer (Loading)
```css
@keyframes shimmer {
  0% { background-position: -1000px 0; }
  100% { background-position: 1000px 0; }
}
```

### Hover Effects
```
Buttons:        Scale(1.02) + Shadow
Cards:          TranslateY(-2px) + Border Glow
Links:          Color transition
Icons:          Rotate(5deg) hoặc Scale(1.1)
```

---

## 8. Layout Grid

### Grid System
```
Columns: 12
Gutter: 24px
Max Width: 1440px
Breakpoints:
- Mobile:  < 640px
- Tablet:  640px - 1024px
- Desktop: > 1024px
- Wide:    > 1440px
```

### Responsive Behavior
```
Mobile:
- Single column layout
- Padding: 16px
- Font sizes: 90% của desktop

Tablet:
- 2-column layout cho cards
- Padding: 24px
- Font sizes: 95% của desktop

Desktop:
- Multi-column layout
- Padding: 32px
- Full font sizes
```

---

## 9. Accessibility

### Contrast Ratios
```
Normal Text:  Tối thiểu 4.5:1
Large Text:   Tối thiểu 3:1
UI Elements:  Tối thiểu 3:1
```

### Focus States
```
Outline: 2px solid #6366F1
Outline Offset: 2px
Border Radius: kế thừa từ element
```

### Interactive States
- Tất cả interactive elements phải có hover state
- Tất cả interactive elements phải có focus state
- Tất cả interactive elements phải có active state

---

## 10. Best Practices

### Do's ✅
- Sử dụng glassmorphism cho cards và elevated surfaces
- Maintain consistent spacing với base unit 8px
- Sử dụng gradient cho primary actions
- Thêm subtle animations để tăng trải nghiệm
- Đảm bảo contrast ratio đủ cao
- Sử dụng backdrop-filter cho depth

### Don'ts ❌
- Không dùng #000000 pure black (dùng #0A0A0F)
- Không overuse animations (gây mất tập trung)
- Không quá nhiều gradients trong một view
- Không bỏ qua focus states
- Không dùng quá nhiều accent colors cùng lúc

---

## 11. Component Examples (Code)

### Glassmorphism Card
```css
.glass-card {
  background: rgba(20, 20, 30, 0.6);
  border: 1px solid rgba(255, 255, 255, 0.1);
  border-radius: 20px;
  padding: 24px;
  backdrop-filter: blur(20px) saturate(180%);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
  transition: all 0.3s ease;
}

.glass-card:hover {
  border-color: rgba(255, 255, 255, 0.2);
  transform: translateY(-2px);
  box-shadow: 0 12px 40px rgba(0, 0, 0, 0.4);
}
```

### Primary Button
```css
.btn-primary {
  background: linear-gradient(135deg, #6366F1, #8B5CF6);
  color: #FFFFFF;
  padding: 12px 24px;
  border-radius: 12px;
  font-weight: 600;
  font-size: 16px;
  border: none;
  box-shadow: 0 4px 20px rgba(99, 102, 241, 0.4);
  transition: all 0.2s ease;
  cursor: pointer;
}

.btn-primary:hover {
  transform: scale(1.02);
  box-shadow: 0 6px 24px rgba(99, 102, 241, 0.5);
}
```

---

## 12. Design Resources

### Tools & Plugins
- **Design Tool:** Figma
- **Color Palette Generator:** Coolors, Adobe Color
- **Gradient Generator:** CSS Gradient
- **Icon Library:** Lucide Icons, Heroicons
- **Font Source:** Google Fonts (Inter)

### Inspiration Sources
- Mobbin.com (UI Patterns)
- Sttch.design (Design System Components)
- Dribbble (Modern Dashboard Designs)
- Runway ML (AI Video Tools)
- Linear.app (Clean UI/UX)
- Notion (Glassmorphism)

---

## 13. Design Workflow & Tips

### Quick Mockup Workflow
**Tip: Tạo mockup nhanh với PowerPoint**

1. **Lấy ảnh reference từ Mobbin/Sttch:**
   - Truy cập [Mobbin.com](https://mobbin.com) hoặc [Sttch.design](https://sttch.design)
   - Tìm kiếm UI patterns phù hợp (dashboard, video player, upload zones...)
   - Screenshot hoặc download các screens reference

2. **Import vào PowerPoint:**
   - Tạo slide với kích thước custom (1920x1080 cho desktop, 375x812 cho mobile)
   - Dán ảnh reference vào slide
   - Set opacity ~30-50% để dùng làm template

3. **Customize cho dự án:**
   - Vẽ shapes (rounded rectangles) theo glassmorphism style
   - Thay đổi menu/navigation phù hợp với ViralVideoAI
   - Điều chỉnh colors theo palette (#6366F1, #8B5CF6)
   - Thêm text với font Inter
   - Export thành PNG/JPG

4. **Alternative Tool: Nanobanana**
   - Sử dụng [Nanobanana](https://nanobanana.app) để edit mockups nhanh
   - Drag & drop UI components
   - Quick export cho presentations

### Prototyping Tips
- **Lo-fi first:** Sketch rough layout trước khi detail
- **Component library:** Tạo reusable components trong Figma/PowerPoint
- **Consistent spacing:** Dùng 8px grid system
- **Dark mode testing:** Preview trên màn hình tối để test contrast
- **Mobile-first:** Design mobile trước, scale lên desktop sau

### Collaboration
- Share PowerPoint mockups với team để align nhanh
- Use Figma cho detailed design handoff
- Export specs từ Figma cho developers (padding, colors, shadows)

---

**Version:** 1.0  
**Last Updated:** December 2024  
**Created for:** ViralVideoAI Project


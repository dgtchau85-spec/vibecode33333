# Component Library - ViralVideoAI

## Component Architecture
Sử dụng **Atomic Design** methodology: Atoms → Molecules → Organisms → Templates → Pages

---

## 🔷 Atoms (Basic Building Blocks)

### Button Component
```typescript
// components/ui/button.tsx
import { cva, type VariantProps } from "class-variance-authority"

const buttonVariants = cva(
  "inline-flex items-center justify-center rounded-xl font-semibold transition-all duration-200",
  {
    variants: {
      variant: {
        primary: "bg-gradient-to-r from-indigo-500 to-purple-600 text-white shadow-[0_4px_20px_rgba(99,102,241,0.4)] hover:scale-[1.02] hover:shadow-[0_6px_24px_rgba(99,102,241,0.5)]",
        secondary: "bg-white/10 border border-white/20 text-white backdrop-blur-[10px] hover:bg-white/15",
        ghost: "bg-transparent text-gray-300 hover:bg-white/5",
        danger: "bg-red-500/20 border border-red-500 text-red-400 hover:bg-red-500/30"
      },
      size: {
        sm: "px-4 py-2 text-sm",
        md: "px-6 py-3 text-base",
        lg: "px-8 py-4 text-lg",
        icon: "h-10 w-10"
      }
    },
    defaultVariants: {
      variant: "primary",
      size: "md"
    }
  }
)

interface ButtonProps extends React.ButtonHTMLAttributes<HTMLButtonElement>,
  VariantProps<typeof buttonVariants> {
  isLoading?: boolean
}

export const Button: React.FC<ButtonProps> = ({
  variant,
  size,
  isLoading,
  children,
  ...props
}) => {
  return (
    <button
      className={buttonVariants({ variant, size })}
      disabled={isLoading}
      {...props}
    >
      {isLoading ? <Spinner /> : children}
    </button>
  )
}
```

### Input Component
```typescript
// components/ui/input.tsx
interface InputProps extends React.InputHTMLAttributes<HTMLInputElement> {
  error?: string
  icon?: React.ReactNode
}

export const Input: React.FC<InputProps> = ({
  error,
  icon,
  className,
  ...props
}) => {
  return (
    <div className="relative w-full">
      {icon && (
        <div className="absolute left-4 top-1/2 -translate-y-1/2 text-gray-400">
          {icon}
        </div>
      )}
      <input
        className={cn(
          "w-full rounded-xl bg-[#1E1E2D]/60 border border-white/10",
          "px-4 py-3.5 text-base text-white placeholder:text-gray-400",
          "backdrop-blur-[10px] transition-all duration-200",
          "focus:border-indigo-500 focus:outline-none focus:ring-4 focus:ring-indigo-500/10",
          error && "border-red-500 focus:border-red-500 focus:ring-red-500/10",
          icon && "pl-12",
          className
        )}
        {...props}
      />
      {error && (
        <p className="mt-2 text-sm text-red-400">{error}</p>
      )}
    </div>
  )
}
```

### Card Component
```typescript
// components/ui/card.tsx
interface CardProps extends React.HTMLAttributes<HTMLDivElement> {
  hover?: boolean
  glow?: boolean
}

export const Card: React.FC<CardProps> = ({
  hover = true,
  glow = false,
  children,
  className,
  ...props
}) => {
  return (
    <div
      className={cn(
        "rounded-[20px] bg-[#14141E]/60 border border-white/10",
        "p-6 backdrop-blur-[20px] backdrop-saturate-[180%]",
        "shadow-[0_8px_32px_rgba(0,0,0,0.3)]",
        "transition-all duration-300",
        hover && "hover:border-white/20 hover:-translate-y-0.5 hover:shadow-[0_12px_40px_rgba(0,0,0,0.4)]",
        glow && "shadow-[0_8px_32px_rgba(99,102,241,0.3)]",
        className
      )}
      {...props}
    >
      {children}
    </div>
  )
}
```

### Badge Component
```typescript
// components/ui/badge.tsx
const badgeVariants = cva(
  "inline-flex items-center rounded-lg px-3 py-1.5 text-sm font-medium",
  {
    variants: {
      variant: {
        primary: "bg-indigo-500/20 text-indigo-300 border border-indigo-500/40",
        success: "bg-green-500/20 text-green-300 border border-green-500/40",
        warning: "bg-amber-500/20 text-amber-300 border border-amber-500/40",
        error: "bg-red-500/20 text-red-300 border border-red-500/40",
        info: "bg-blue-500/20 text-blue-300 border border-blue-500/40"
      }
    },
    defaultVariants: {
      variant: "primary"
    }
  }
)

export const Badge: React.FC<VariantProps<typeof badgeVariants>> = ({
  variant,
  children
}) => {
  return (
    <span className={badgeVariants({ variant })}>
      {children}
    </span>
  )
}
```

### Progress Bar
```typescript
// components/ui/progress.tsx
interface ProgressProps {
  value: number // 0-100
  showLabel?: boolean
}

export const Progress: React.FC<ProgressProps> = ({
  value,
  showLabel = false
}) => {
  return (
    <div className="w-full">
      <div className="h-2 rounded-full bg-white/10 overflow-hidden">
        <div
          className="h-full bg-gradient-to-r from-indigo-500 to-purple-600 transition-all duration-300 ease-out"
          style={{ width: `${Math.min(100, Math.max(0, value))}%` }}
        />
      </div>
      {showLabel && (
        <p className="mt-2 text-sm text-gray-400 text-right">
          {Math.round(value)}%
        </p>
      )}
    </div>
  )
}
```

---

## 🔶 Molecules (Simple Component Groups)

### URL Input with Platform Detection
```typescript
// components/molecules/URLInput.tsx
import { Input } from '@/components/ui/input'
import { Youtube, Music2, Facebook, Instagram } from 'lucide-react'

interface URLInputProps {
  value: string
  onChange: (value: string) => void
  onSubmit: () => void
}

export const URLInput: React.FC<URLInputProps> = ({
  value,
  onChange,
  onSubmit
}) => {
  const detectPlatform = (url: string) => {
    if (url.includes('youtube.com') || url.includes('youtu.be')) return 'youtube'
    if (url.includes('tiktok.com')) return 'tiktok'
    if (url.includes('facebook.com')) return 'facebook'
    if (url.includes('instagram.com')) return 'instagram'
    return null
  }

  const platform = detectPlatform(value)

  const getPlatformIcon = () => {
    switch(platform) {
      case 'youtube': return <Youtube className="w-5 h-5 text-red-500" />
      case 'tiktok': return <Music2 className="w-5 h-5 text-white" />
      case 'facebook': return <Facebook className="w-5 h-5 text-blue-500" />
      case 'instagram': return <Instagram className="w-5 h-5 text-pink-500" />
      default: return null
    }
  }

  return (
    <div className="flex gap-3">
      <Input
        value={value}
        onChange={(e) => onChange(e.target.value)}
        placeholder="Dán link YouTube, TikTok, Facebook, Instagram..."
        icon={getPlatformIcon()}
        onKeyDown={(e) => e.key === 'Enter' && onSubmit()}
      />
      <Button onClick={onSubmit} size="md">
        Phân tích
      </Button>
    </div>
  )
}
```

### File Upload Zone
```typescript
// components/molecules/FileUploadZone.tsx
import { useDropzone } from 'react-dropzone'
import { Upload, File, FileAudio } from 'lucide-react'

interface FileUploadZoneProps {
  onFileSelect: (file: File) => void
  maxSize?: number // in MB
}

export const FileUploadZone: React.FC<FileUploadZoneProps> = ({
  onFileSelect,
  maxSize = 500
}) => {
  const { getRootProps, getInputProps, isDragActive } = useDropzone({
    accept: {
      'video/*': ['.mp4', '.mov', '.avi'],
      'audio/*': ['.mp3', '.wav']
    },
    maxSize: maxSize * 1024 * 1024,
    onDrop: (files) => files[0] && onFileSelect(files[0])
  })

  return (
    <div
      {...getRootProps()}
      className={cn(
        "rounded-2xl border-2 border-dashed border-indigo-500/30",
        "bg-indigo-500/5 p-12 text-center cursor-pointer",
        "transition-all duration-300 min-h-[200px]",
        "flex flex-col items-center justify-center",
        isDragActive && "border-indigo-500 bg-indigo-500/10 scale-[1.02]"
      )}
    >
      <input {...getInputProps()} />
      <Upload className="w-8 h-8 text-indigo-500 mb-4" />
      <p className="text-gray-300 text-lg mb-2">
        {isDragActive
          ? "Thả file vào đây..."
          : "Kéo thả file vào đây hoặc click để chọn"
        }
      </p>
      <p className="text-gray-500 text-sm">
        Hỗ trợ: MP4, MOV, AVI, MP3, WAV (Tối đa {maxSize}MB)
      </p>
    </div>
  )
}
```

### Timestamp Link
```typescript
// components/molecules/TimestampLink.tsx
interface TimestampLinkProps {
  timestamp: string // "00:12"
  text: string
  onClick: (time: number) => void
  isActive?: boolean
}

export const TimestampLink: React.FC<TimestampLinkProps> = ({
  timestamp,
  text,
  onClick,
  isActive = false
}) => {
  const parseTimestamp = (ts: string) => {
    const [min, sec] = ts.split(':').map(Number)
    return min * 60 + sec
  }

  return (
    <div
      className={cn(
        "flex gap-3 p-3 rounded-lg cursor-pointer transition-all duration-200",
        "hover:bg-white/5",
        isActive && "bg-indigo-500/20 border border-indigo-500/40"
      )}
      onClick={() => onClick(parseTimestamp(timestamp))}
    >
      <span className="text-indigo-400 font-mono text-sm font-semibold">
        {timestamp}
      </span>
      <p className="text-gray-300 text-sm leading-relaxed">{text}</p>
    </div>
  )
}
```

### Script Variant Card
```typescript
// components/molecules/ScriptVariantCard.tsx
import { Badge } from '@/components/ui/badge'

interface ScriptVariantCardProps {
  title: string
  icon: string
  badgeVariant: 'primary' | 'success' | 'warning' | 'error' | 'info'
  content: string
  isSelected?: boolean
  onClick?: () => void
}

export const ScriptVariantCard: React.FC<ScriptVariantCardProps> = ({
  title,
  icon,
  badgeVariant,
  content,
  isSelected,
  onClick
}) => {
  return (
    <Card
      className={cn(
        "cursor-pointer",
        isSelected && "border-indigo-500 bg-indigo-500/10"
      )}
      onClick={onClick}
    >
      <div className="flex items-center gap-3 mb-4">
        <span className="text-3xl">{icon}</span>
        <Badge variant={badgeVariant}>{title}</Badge>
      </div>
      <div className="text-gray-300 text-base leading-relaxed whitespace-pre-wrap font-mono">
        {content}
      </div>
    </Card>
  )
}
```

---

## 🔸 Organisms (Complex Components)

### Video Player with Transcript Sync
```typescript
// components/organisms/VideoPlayerWithTranscript.tsx
import Plyr from 'plyr-react'
import 'plyr-react/plyr.css'

interface TranscriptSegment {
  timestamp: string
  text: string
  startTime: number
}

interface VideoPlayerWithTranscriptProps {
  videoUrl: string
  transcript: TranscriptSegment[]
}

export const VideoPlayerWithTranscript: React.FC<VideoPlayerWithTranscriptProps> = ({
  videoUrl,
  transcript
}) => {
  const [currentTime, setCurrentTime] = useState(0)
  const playerRef = useRef<Plyr>(null)

  const handleTimestampClick = (time: number) => {
    if (playerRef.current?.plyr) {
      playerRef.current.plyr.currentTime = time
      playerRef.current.plyr.play()
    }
  }

  return (
    <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
      {/* Video Player */}
      <Card className="aspect-video">
        <Plyr
          ref={playerRef}
          source={{
            type: 'video',
            sources: [{ src: videoUrl }]
          }}
          options={{
            controls: ['play', 'progress', 'current-time', 'mute', 'volume', 'fullscreen']
          }}
          onTimeUpdate={(e) => setCurrentTime(e.detail.plyr.currentTime)}
        />
      </Card>

      {/* Transcript Panel */}
      <Card className="max-h-[500px] overflow-y-auto custom-scrollbar">
        <h3 className="text-xl font-semibold text-white mb-4">Transcript</h3>
        <div className="space-y-2">
          {transcript.map((segment, index) => (
            <TimestampLink
              key={index}
              timestamp={segment.timestamp}
              text={segment.text}
              onClick={handleTimestampClick}
              isActive={currentTime >= segment.startTime && currentTime < (transcript[index + 1]?.startTime || Infinity)}
            />
          ))}
        </div>
      </Card>
    </div>
  )
}
```

### Deep Analysis Display
```typescript
// components/organisms/DeepAnalysisDisplay.tsx
interface AnalysisData {
  summary: string
  structure: {
    hook: { timestamp: string; description: string }
    body: { timestamp: string; description: string }
    cta: { timestamp: string; description: string }
  }
  toneAndMood: string[]
  retentionPoints: Array<{ timestamp: string; description: string }>
}

export const DeepAnalysisDisplay: React.FC<{ data: AnalysisData }> = ({ data }) => {
  return (
    <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
      {/* Summary Card */}
      <Card glow className="md:col-span-2">
        <div className="flex items-center gap-3 mb-4">
          <span className="text-3xl">✨</span>
          <h3 className="text-2xl font-semibold text-white">Tóm tắt nội dung</h3>
        </div>
        <p className="text-gray-300 leading-relaxed">{data.summary}</p>
      </Card>

      {/* Structure Card */}
      <Card>
        <h3 className="text-xl font-semibold text-white mb-4">Cấu trúc video</h3>
        <div className="space-y-4">
          <StructureSection
            icon="🎣"
            label="Hook"
            color="indigo"
            timestamp={data.structure.hook.timestamp}
            description={data.structure.hook.description}
          />
          <StructureSection
            icon="📝"
            label="Body"
            color="green"
            timestamp={data.structure.body.timestamp}
            description={data.structure.body.description}
          />
          <StructureSection
            icon="📢"
            label="CTA"
            color="amber"
            timestamp={data.structure.cta.timestamp}
            description={data.structure.cta.description}
          />
        </div>
      </Card>

      {/* Tone & Mood Card */}
      <Card>
        <div className="flex items-center gap-3 mb-4">
          <span className="text-3xl">🎭</span>
          <h3 className="text-xl font-semibold text-white">Tone & Mood</h3>
        </div>
        <div className="flex flex-wrap gap-2">
          {data.toneAndMood.map((tone, index) => (
            <Badge key={index} variant="primary">{tone}</Badge>
          ))}
        </div>
      </Card>

      {/* Retention Points Card */}
      <Card className="md:col-span-2">
        <div className="flex items-center gap-3 mb-4">
          <span className="text-3xl">🔥</span>
          <h3 className="text-xl font-semibold text-white">Retention Points</h3>
        </div>
        <div className="space-y-3">
          {data.retentionPoints.map((point, index) => (
            <div key={index} className="flex items-start gap-4">
              <Badge variant="error">{point.timestamp}</Badge>
              <p className="text-gray-300 text-sm">{point.description}</p>
            </div>
          ))}
        </div>
      </Card>
    </div>
  )
}
```

### Script Generation Tabs
```typescript
// components/organisms/ScriptGenerationTabs.tsx
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs'

interface ScriptVariant {
  id: string
  title: string
  icon: string
  badgeVariant: 'primary' | 'success' | 'warning' | 'error' | 'info'
  content: string
  headline: string
  caption: string
  visualCues: Array<{ scene: number; description: string; duration: string }>
}

export const ScriptGenerationTabs: React.FC<{ variants: ScriptVariant[] }> = ({ variants }) => {
  return (
    <Tabs defaultValue={variants[0]?.id} className="w-full">
      {/* Tabs Header */}
      <TabsList className="bg-white/5 p-1 rounded-xl">
        {variants.map((variant) => (
          <TabsTrigger
            key={variant.id}
            value={variant.id}
            className="data-[state=active]:bg-indigo-500/20 data-[state=active]:border data-[state=active]:border-indigo-500/40"
          >
            <span className="mr-2">{variant.icon}</span>
            {variant.title}
          </TabsTrigger>
        ))}
      </TabsList>

      {/* Tabs Content */}
      {variants.map((variant) => (
        <TabsContent key={variant.id} value={variant.id} className="mt-6 space-y-6">
          {/* Script Content */}
          <Card>
            <h4 className="text-lg font-semibold text-white mb-4">Kịch bản</h4>
            <pre className="text-gray-300 text-base leading-relaxed whitespace-pre-wrap font-mono">
              {variant.content}
            </pre>
          </Card>

          {/* Headline */}
          <Card glow>
            <div className="flex items-center gap-3 mb-3">
              <span className="text-2xl">💡</span>
              <h4 className="text-lg font-semibold text-white">Tiêu đề đề xuất</h4>
            </div>
            <p className="text-white text-xl font-semibold">{variant.headline}</p>
          </Card>

          {/* Caption */}
          <Card>
            <div className="flex items-center gap-3 mb-3">
              <span className="text-2xl">✍️</span>
              <h4 className="text-lg font-semibold text-white">Mô tả đề xuất</h4>
            </div>
            <p className="text-gray-300 leading-relaxed">{variant.caption}</p>
          </Card>

          {/* Visual Cues */}
          <Card>
            <div className="flex items-center gap-3 mb-4">
              <span className="text-2xl">🎬</span>
              <h4 className="text-lg font-semibold text-white">Gợi ý phân cảnh</h4>
            </div>
            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
              {variant.visualCues.map((cue, index) => (
                <div
                  key={index}
                  className="relative rounded-xl bg-white/5 border border-white/10 p-4 hover:border-white/20 transition-all"
                >
                  <div className="absolute top-2 left-2">
                    <Badge variant="primary">Scene {cue.scene}</Badge>
                  </div>
                  <div className="absolute top-2 right-2">
                    <Badge variant="info">{cue.duration}</Badge>
                  </div>
                  <div className="aspect-video bg-white/5 rounded-lg mb-3 mt-6" />
                  <p className="text-gray-300 text-sm">{cue.description}</p>
                </div>
              ))}
            </div>
          </Card>
        </TabsContent>
      ))}
    </Tabs>
  )
}
```

### Rich Text Editor
```typescript
// components/organisms/RichTextEditor.tsx
import { useEditor, EditorContent } from '@tiptap/react'
import StarterKit from '@tiptap/starter-kit'
import { Bold, Italic, List, ListOrdered } from 'lucide-react'

export const RichTextEditor: React.FC<{ content: string; onChange: (html: string) => void }> = ({
  content,
  onChange
}) => {
  const editor = useEditor({
    extensions: [StarterKit],
    content,
    onUpdate: ({ editor }) => {
      onChange(editor.getHTML())
    }
  })

  return (
    <Card className="min-h-[400px]">
      {/* Toolbar */}
      <div className="sticky top-0 bg-[#14141E]/95 backdrop-blur-[10px] border-b border-white/10 rounded-t-2xl p-3 flex gap-2">
        <Button
          size="icon"
          variant="ghost"
          onClick={() => editor?.chain().focus().toggleBold().run()}
        >
          <Bold className="w-4 h-4" />
        </Button>
        <Button
          size="icon"
          variant="ghost"
          onClick={() => editor?.chain().focus().toggleItalic().run()}
        >
          <Italic className="w-4 h-4" />
        </Button>
        <Button
          size="icon"
          variant="ghost"
          onClick={() => editor?.chain().focus().toggleBulletList().run()}
        >
          <List className="w-4 h-4" />
        </Button>
        <Button
          size="icon"
          variant="ghost"
          onClick={() => editor?.chain().focus().toggleOrderedList().run()}
        >
          <ListOrdered className="w-4 h-4" />
        </Button>
      </div>

      {/* Editor Content */}
      <EditorContent
        editor={editor}
        className="prose prose-invert max-w-none p-6 min-h-[350px] focus:outline-none"
      />
    </Card>
  )
}
```

---

## 📱 Responsive Behavior

### Breakpoints
```typescript
// lib/breakpoints.ts
export const breakpoints = {
  sm: '640px',
  md: '768px',
  lg: '1024px',
  xl: '1280px',
  '2xl': '1536px'
}

// Usage in Tailwind
<div className="
  grid
  grid-cols-1
  md:grid-cols-2
  lg:grid-cols-3
  gap-4
  md:gap-6
">
```

---

## 🎭 Custom Scrollbar
```css
/* globals.css */
.custom-scrollbar::-webkit-scrollbar {
  width: 8px;
}

.custom-scrollbar::-webkit-scrollbar-track {
  background: rgba(255, 255, 255, 0.05);
  border-radius: 10px;
}

.custom-scrollbar::-webkit-scrollbar-thumb {
  background: rgba(99, 102, 241, 0.5);
  border-radius: 10px;
}

.custom-scrollbar::-webkit-scrollbar-thumb:hover {
  background: rgba(99, 102, 241, 0.7);
}
```

---

**Version:** 1.0  
**Last Updated:** December 2024  
**Created for:** ViralVideoAI Project


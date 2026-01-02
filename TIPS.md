# Tips & Tricks - ViralVideoAI Development

## 🎨 Design & Prototyping Tips

### Tip #1: Quick Mockup với PowerPoint
**Problem:** Cần tạo mockup nhanh để align team nhưng không muốn mất thời gian với Figma phức tạp.

**Solution:**
1. **Lấy reference từ Mobbin/Sttch:**
   - Truy cập [Mobbin.com](https://mobbin.com) hoặc [Sttch.design](https://sttch.design)
   - Search: "dashboard dark mode", "video player", "AI tool interface"
   - Screenshot các screens phù hợp

2. **Import vào PowerPoint:**
   ```
   File > Page Setup > Custom Slide Size
   - Desktop: 1920 x 1080
   - Mobile: 375 x 812
   ```
   - Insert ảnh reference
   - Set opacity 30-50% (làm template)
   - Layer lên trên để trace

3. **Customize:**
   - Vẽ shapes (Rounded Rectangle)
   - Apply colors: #6366F1, #8B5CF6
   - Thêm text với font Inter
   - Adjust spacing dựa theo 8px grid
   - Thay menu/components cho phù hợp với ViralVideoAI

4. **Export & Share:**
   - File > Export > PNG/JPEG (High quality)
   - Share với team qua Slack/Discord
   - Nhanh hơn nhiều so với Figma!

**Alternative Tool:** [Nanobanana](https://nanobanana.app)
- Drag & drop UI components
- Quick edits
- Export ready-to-present mockups

---

### Tip #2: Glassmorphism Generator
**Problem:** Khó tạo glassmorphism effect chính xác.

**Solution:** Sử dụng online generators

**Best Generator:** [CSS Glass](https://css.glass/)
```css
/* Example output */
background: rgba(20, 20, 30, 0.6);
backdrop-filter: blur(20px) saturate(180%);
border: 1px solid rgba(255, 255, 255, 0.1);
```

**Quick Copy-Paste:**
```css
/* Card Glassmorphism */
.glass-card {
  background: rgba(20, 20, 30, 0.6);
  backdrop-filter: blur(20px) saturate(180%);
  border: 1px solid rgba(255, 255, 255, 0.1);
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
}

/* Input Glassmorphism */
.glass-input {
  background: rgba(30, 30, 45, 0.6);
  backdrop-filter: blur(10px);
  border: 1px solid rgba(255, 255, 255, 0.1);
}
```

---

### Tip #3: Gradient Generator
**Problem:** Tạo gradient đẹp và on-brand.

**Tools:**
- [CSS Gradient](https://cssgradient.io/)
- [Mesh Gradients](https://meshgradient.com/)

**ViralVideoAI Presets:**
```css
/* Primary Button */
background: linear-gradient(135deg, #6366F1 0%, #8B5CF6 100%);

/* Subtle Background */
background: linear-gradient(180deg, 
  rgba(99, 102, 241, 0.1) 0%, 
  rgba(139, 92, 246, 0.05) 50%,
  transparent 100%);

/* Hero Mesh */
background: 
  radial-gradient(at 20% 30%, rgba(99, 102, 241, 0.3) 0px, transparent 50%),
  radial-gradient(at 80% 70%, rgba(139, 92, 246, 0.3) 0px, transparent 50%);
```

---

## 💻 Development Tips

### Tip #4: Refactor Tech Stack Command
**Problem:** Cần quickly scaffold components với đúng style.

**Solution:** Tạo custom CLI snippets

#### VS Code Snippets
```json
// .vscode/snippets.code-snippets
{
  "Glass Card Component": {
    "prefix": "glass-card",
    "body": [
      "<Card",
      "  className=\"rounded-[20px] bg-[#14141E]/60 border border-white/10\"",
      "  \"p-6 backdrop-blur-[20px] backdrop-saturate-[180%]\"",
      "  \"shadow-[0_8px_32px_rgba(0,0,0,0.3)]\"",
      ">",
      "  $1",
      "</Card>"
    ]
  },
  "Primary Button": {
    "prefix": "btn-primary",
    "body": [
      "<Button",
      "  className=\"bg-gradient-to-r from-indigo-500 to-purple-600\"",
      "  onClick={$1}",
      ">",
      "  $2",
      "</Button>"
    ]
  }
}
```

#### Terminal Aliases
```bash
# ~/.bashrc or ~/.zshrc

# Quick component creation
alias new-component="npx shadcn-ui add"

# Start dev servers (both frontend & backend)
alias dev-all="concurrently \"cd frontend && npm run dev\" \"cd backend && uvicorn main:app --reload\""

# Quick Git workflow
alias gac="git add . && git commit -m"
alias gp="git push origin main"
```

---

### Tip #5: Environment Variables Helper
**Problem:** Quên setup .env variables.

**Solution:** Create .env.example files

#### Frontend (.env.example)
```bash
# API Configuration
NEXT_PUBLIC_API_URL=http://localhost:8000
NEXT_PUBLIC_APP_URL=http://localhost:3000

# Analytics (Optional)
NEXT_PUBLIC_GA_ID=

# Sentry (Optional)
NEXT_PUBLIC_SENTRY_DSN=
```

#### Backend (.env.example)
```bash
# AI/ML APIs
GEMINI_API_KEY=your_gemini_key_here
OPENAI_API_KEY=your_openai_key_here

# Database
DATABASE_URL=postgresql://user:password@localhost:5432/viralvideoai
REDIS_URL=redis://localhost:6379

# Security
SECRET_KEY=your_secret_key_here
ALLOWED_ORIGINS=http://localhost:3000,https://yourdomain.com

# Storage (Optional)
AWS_ACCESS_KEY_ID=
AWS_SECRET_ACCESS_KEY=
S3_BUCKET_NAME=
```

**Quick Copy:**
```bash
# First time setup
cp .env.example .env
# Then edit .env with your actual values
```

---

### Tip #6: Fast API Testing
**Problem:** Testing API endpoints manually is tedious.

**Solution:** Use REST Client VS Code extension

#### Create `api-test.http`
```http
### Health Check
GET http://localhost:8000/health

### Download Video
POST http://localhost:8000/api/download
Content-Type: application/json

{
  "url": "https://www.youtube.com/watch?v=dQw4w9WgXcQ"
}

### Upload File
POST http://localhost:8000/api/upload
Content-Type: multipart/form-data; boundary=----WebKitFormBoundary

------WebKitFormBoundary
Content-Disposition: form-data; name="file"; filename="video.mp4"

< ./test-files/video.mp4
------WebKitFormBoundary--

### Get Transcript
GET http://localhost:8000/api/transcript/{{video_id}}

### Generate Script
POST http://localhost:8000/api/generate-script
Content-Type: application/json

{
  "transcript": "Your transcript here...",
  "variant": "educational"
}
```

Click "Send Request" để test ngay trong VS Code!

---

### Tip #7: Component Development in Isolation
**Problem:** Testing components in full app is slow.

**Solution:** Use Storybook hoặc simple dev page

#### Quick Dev Page Method
```typescript
// app/dev/page.tsx (chỉ dùng trong development)
import { Button } from '@/components/ui/button'
import { Card } from '@/components/ui/card'
import { URLInput } from '@/components/molecules/URLInput'

export default function DevPage() {
  return (
    <div className="min-h-screen bg-[#0A0A0F] p-8">
      <h1 className="text-3xl text-white mb-8">Component Playground</h1>
      
      {/* Test components here */}
      <div className="space-y-8">
        <section>
          <h2 className="text-xl text-white mb-4">Buttons</h2>
          <div className="flex gap-4">
            <Button variant="primary">Primary</Button>
            <Button variant="secondary">Secondary</Button>
            <Button variant="ghost">Ghost</Button>
          </div>
        </section>

        <section>
          <h2 className="text-xl text-white mb-4">URL Input</h2>
          <URLInput
            value=""
            onChange={() => {}}
            onSubmit={() => {}}
          />
        </section>
      </div>
    </div>
  )
}
```

Access at: `http://localhost:3000/dev`

---

## 🐛 Debugging Tips

### Tip #8: FFmpeg Debugging
**Problem:** FFmpeg errors are cryptic.

**Solution:** Add verbose logging

```python
import subprocess
import logging

logger = logging.getLogger(__name__)

def extract_audio(video_path: str, output_path: str):
    cmd = [
        'ffmpeg',
        '-i', video_path,
        '-vn',  # No video
        '-acodec', 'libmp3lame',
        '-ar', '16000',  # 16kHz (Whisper optimal)
        '-ac', '1',  # Mono
        '-b:a', '64k',  # Bitrate
        output_path
    ]
    
    try:
        result = subprocess.run(
            cmd,
            capture_output=True,
            text=True,
            check=True
        )
        logger.info(f"FFmpeg output: {result.stdout}")
        return output_path
    except subprocess.CalledProcessError as e:
        logger.error(f"FFmpeg error: {e.stderr}")
        raise
```

**Common FFmpeg Issues:**
```bash
# Not installed
# Fix: sudo apt install ffmpeg

# Permission denied
# Fix: chmod +x /path/to/ffmpeg

# Codec not found
# Fix: ffmpeg -codecs | grep libmp3lame
```

---

### Tip #9: AI API Response Logging
**Problem:** Debug AI responses is hard.

**Solution:** Log with context

```python
import json
import logging
from datetime import datetime

logger = logging.getLogger(__name__)

def call_gemini_api(prompt: str):
    # ... API call logic
    
    # Log request
    logger.info(f"""
    === GEMINI API REQUEST ===
    Timestamp: {datetime.now().isoformat()}
    Prompt Length: {len(prompt)} chars
    Prompt Preview: {prompt[:200]}...
    """)
    
    response = model.generate_content(prompt)
    
    # Log response
    logger.info(f"""
    === GEMINI API RESPONSE ===
    Response Length: {len(response.text)} chars
    Tokens Used: {response.usage_metadata.total_token_count}
    Response Preview: {response.text[:200]}...
    """)
    
    # Save full logs to file (optional)
    with open(f'logs/ai_requests_{datetime.now().date()}.json', 'a') as f:
        json.dump({
            'timestamp': datetime.now().isoformat(),
            'prompt': prompt,
            'response': response.text,
            'tokens': response.usage_metadata.total_token_count
        }, f)
        f.write('\n')
    
    return response.text
```

---

### Tip #10: Frontend State Debugging
**Problem:** Zustand state changes hard to track.

**Solution:** Use Redux DevTools

```typescript
// stores/videoStore.ts
import { create } from 'zustand'
import { devtools } from 'zustand/middleware'

interface VideoState {
  // ... state types
}

export const useVideoStore = create<VideoState>()(
  devtools(
    (set) => ({
      // ... state
    }),
    { name: 'VideoStore' }
  )
)
```

Install Redux DevTools extension, then monitor state changes in real-time!

---

## 🚀 Performance Tips

### Tip #11: Optimize Large Video Files
**Problem:** Large files slow down upload/processing.

**Solution:** Client-side compression before upload

```typescript
// lib/video-compression.ts
import Compressor from 'compressorjs'

export const compressVideo = (file: File): Promise<File> => {
  return new Promise((resolve, reject) => {
    new Compressor(file, {
      quality: 0.8,
      maxWidth: 1920,
      maxHeight: 1080,
      success: (result) => resolve(result as File),
      error: reject
    })
  })
}

// Usage
const compressed = await compressVideo(originalFile)
// Upload compressed file instead
```

---

### Tip #12: Lazy Load Heavy Components
**Problem:** Initial page load is slow.

**Solution:** Use Next.js dynamic imports

```typescript
// app/dashboard/page.tsx
import dynamic from 'next/dynamic'

// Lazy load heavy components
const VideoPlayerWithTranscript = dynamic(
  () => import('@/components/organisms/VideoPlayerWithTranscript'),
  { 
    loading: () => <LoadingSkeleton />,
    ssr: false  // Don't render on server
  }
)

const RichTextEditor = dynamic(
  () => import('@/components/organisms/RichTextEditor'),
  { ssr: false }
)

export default function DashboardPage() {
  return (
    <div>
      <VideoPlayerWithTranscript {...props} />
      <RichTextEditor {...props} />
    </div>
  )
}
```

---

### Tip #13: Cache AI Responses
**Problem:** Repeated API calls are expensive.

**Solution:** Redis caching

```python
import redis
import json
import hashlib

redis_client = redis.from_url(os.getenv("REDIS_URL"))

def get_cached_analysis(transcript: str):
    # Create hash of transcript as cache key
    cache_key = f"analysis:{hashlib.md5(transcript.encode()).hexdigest()}"
    
    # Check cache
    cached = redis_client.get(cache_key)
    if cached:
        return json.loads(cached)
    
    # If not cached, generate
    analysis = analyze_with_ai(transcript)
    
    # Cache for 7 days
    redis_client.setex(
        cache_key,
        60 * 60 * 24 * 7,
        json.dumps(analysis)
    )
    
    return analysis
```

**Savings:**
- Response time: 5s → 50ms
- API cost: $0.01 per request → $0 (cached)

---

## 🎯 Productivity Tips

### Tip #14: Keyboard Shortcuts
**VS Code Custom Shortcuts:**
```json
// keybindings.json
[
  {
    "key": "ctrl+shift+c",
    "command": "editor.action.addCommentLine"
  },
  {
    "key": "ctrl+shift+r",
    "command": "workbench.action.tasks.runTask",
    "args": "npm: dev"
  }
]
```

**Browser DevTools:**
- `Cmd/Ctrl + Shift + P`: Command palette
- `Cmd/Ctrl + Shift + M`: Mobile view
- `Cmd/Ctrl + Shift + C`: Inspect element

---

### Tip #15: Git Workflow Automation
**Problem:** Repetitive git commands.

**Solution:** Git aliases

```bash
# ~/.gitconfig
[alias]
  # Quick commit
  ac = !git add -A && git commit -m
  
  # Undo last commit (keep changes)
  undo = reset HEAD~1 --soft
  
  # Pretty log
  lg = log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit
  
  # Stash with message
  stash-msg = stash save
  
  # Quick push
  pushup = !git push -u origin $(git branch --show-current)
```

**Usage:**
```bash
git ac "Add new feature"
git lg
git pushup
```

---

### Tip #16: Prompt Engineering Templates
**Problem:** Inconsistent AI output quality.

**Solution:** Use structured prompts

#### Analysis Prompt Template
```python
ANALYSIS_PROMPT = """
You are an expert content analyst specializing in viral video content.

VIDEO TRANSCRIPT:
{transcript}

VIDEO METADATA:
- Duration: {duration}
- Platform: {platform}
- Language: {language}

TASK:
Analyze this video and provide:

1. SUMMARY (3-5 sentences):
   - Main topic
   - Key points
   - Overall message

2. STRUCTURE:
   - Hook (0-10s): Describe opening and timestamp
   - Body: Main content segments with timestamps
   - CTA: Call-to-action and timestamp

3. TONE & MOOD:
   - List 3-5 descriptive words
   - Examples: Energetic, Professional, Casual, Inspiring, etc.

4. RETENTION POINTS (3-5 moments):
   - Timestamp
   - What makes it engaging
   - Why viewers would keep watching

FORMAT: Return as valid JSON with these exact keys:
{
  "summary": "...",
  "structure": {
    "hook": {"timestamp": "00:05", "description": "..."},
    "body": {"timestamp": "00:15", "description": "..."},
    "cta": {"timestamp": "08:45", "description": "..."}
  },
  "tone_and_mood": ["word1", "word2", ...],
  "retention_points": [
    {"timestamp": "00:30", "description": "..."},
    ...
  ]
}
"""
```

#### Script Generation Prompt Template
```python
SCRIPT_GENERATION_PROMPT = """
You are a viral content scriptwriter.

ORIGINAL VIDEO ANALYSIS:
{analysis_json}

TASK:
Create {variant_type} script variant based on the analysis.

VARIANT TYPE: {variant_type}
- If "debate": Create controversial/discussion-provoking angle
- If "educational": Create teaching/tutorial format
- If "storytelling": Create narrative-driven format
- If "how-to": Create step-by-step guide format

REQUIREMENTS:
- Script length: 60-90 seconds when read aloud
- Keep core message from original
- Add {variant_type} specific elements
- Use simple, conversational language
- Include timestamps for key moments

ALSO PROVIDE:
1. Headline (5-10 words, attention-grabbing)
2. Caption (2-3 sentences, with emojis)
3. Visual Cues (3-5 scene suggestions)

FORMAT: Return as JSON
"""
```

---

## 🎓 Learning Resources

### Must-Read Docs
- [Next.js Docs](https://nextjs.org/docs)
- [FastAPI Docs](https://fastapi.tiangolo.com/)
- [Tailwind CSS](https://tailwindcss.com/docs)
- [Framer Motion](https://www.framer.com/motion/)

### Design Inspiration
- [Mobbin](https://mobbin.com) - Mobile & web UI patterns
- [Sttch](https://sttch.design) - Design systems
- [Dribbble](https://dribbble.com/tags/dashboard) - Dashboard designs
- [Awwwards](https://www.awwwards.com/) - Award-winning sites

### AI/ML Resources
- [OpenAI Cookbook](https://cookbook.openai.com/)
- [Google AI Studio](https://aistudio.google.com/)
- [Prompt Engineering Guide](https://www.promptingguide.ai/)

---

## 🔥 Pro Tips

1. **Always start with mockups** - 1 hour mockup saves 10 hours coding
2. **Test on real devices** - Emulators lie, devices don't
3. **Cache everything possible** - Speed is a feature
4. **Log everything** - Future debugging will thank you
5. **User feedback > Your opinion** - Build what users want, not what you think they want
6. **Performance budget** - Set targets and measure
7. **Accessibility from day 1** - Retrofitting is painful
8. **Document as you code** - Future you will appreciate it

---

**Version:** 1.0  
**Last Updated:** December 2024  
**Created for:** ViralVideoAI Project

Happy coding! 🚀


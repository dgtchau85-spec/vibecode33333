# Tech Stack - ViralVideoAI

## Overview
Full-stack application sử dụng modern tech stack với focus vào AI/ML processing và real-time user experience.

---

## 🎨 Frontend Stack

### Core Framework
```json
{
  "framework": "Next.js 14+",
  "runtime": "Node.js 20+",
  "language": "TypeScript 5.3+",
  "package-manager": "pnpm (recommended) / npm / yarn"
}
```

**Lý do chọn Next.js:**
- ✅ Server-side rendering (SEO friendly)
- ✅ API routes (Backend for Frontend pattern)
- ✅ File-based routing
- ✅ Image optimization built-in
- ✅ Excellent developer experience
- ✅ Production-ready với Vercel

### Styling & UI

#### CSS Framework
```bash
# Tailwind CSS v3.4+
npm install -D tailwindcss postcss autoprefixer
npm install tailwindcss-animate class-variance-authority clsx tailwind-merge
```

**Tailwind Config:**
```javascript
// tailwind.config.js
module.exports = {
  darkMode: 'class',
  theme: {
    extend: {
      colors: {
        'bg-primary': '#0A0A0F',
        'bg-secondary': '#12121A',
        'accent-primary': '#6366F1',
        'accent-secondary': '#8B5CF6',
      },
      backdropBlur: {
        'glass': '20px',
      },
      borderRadius: {
        'card': '20px',
      }
    }
  },
  plugins: [require('tailwindcss-animate')],
}
```

#### Component Library
```bash
# Shadcn/UI (Copy-paste components)
npx shadcn-ui@latest init

# Core components to install:
npx shadcn-ui@latest add button
npx shadcn-ui@latest add input
npx shadcn-ui@latest add card
npx shadcn-ui@latest add dialog
npx shadcn-ui@latest add tabs
npx shadcn-ui@latest add dropdown-menu
npx shadcn-ui@latest add progress
npx shadcn-ui@latest add toast
```

**Additional UI Libraries:**
```bash
# Icons
npm install lucide-react

# Animations
npm install framer-motion

# Drag & Drop
npm install react-dropzone

# Toast Notifications
npm install sonner
```

### State Management
```bash
# Zustand (Lightweight & Simple)
npm install zustand

# Alternative: TanStack Query for server state
npm install @tanstack/react-query
```

**Zustand Store Example:**
```typescript
// stores/videoStore.ts
import { create } from 'zustand'

interface VideoState {
  videoUrl: string | null
  transcript: string | null
  analysis: any | null
  setVideoUrl: (url: string) => void
  setTranscript: (text: string) => void
}

export const useVideoStore = create<VideoState>((set) => ({
  videoUrl: null,
  transcript: null,
  analysis: null,
  setVideoUrl: (url) => set({ videoUrl: url }),
  setTranscript: (text) => set({ transcript: text }),
}))
```

### Video Player
```bash
# Option 1: Plyr (Recommended)
npm install plyr plyr-react

# Option 2: Video.js
npm install video.js @types/video.js
```

### Rich Text Editor
```bash
# Tiptap (Recommended - Modern & Extensible)
npm install @tiptap/react @tiptap/starter-kit @tiptap/extension-placeholder

# Or Lexical (Facebook's editor)
npm install lexical @lexical/react
```

### Form Handling
```bash
# React Hook Form + Zod validation
npm install react-hook-form zod @hookform/resolvers
```

---

## ⚙️ Backend Stack

### Core Framework
```json
{
  "framework": "FastAPI",
  "language": "Python 3.11+",
  "async": "asyncio + uvicorn",
  "package-manager": "pip / poetry"
}
```

**Installation:**
```bash
# Create virtual environment
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate

# Install FastAPI
pip install fastapi[all] uvicorn[standard]
```

### Video Processing

#### Download & Processing
```bash
# yt-dlp (Video downloader)
pip install yt-dlp

# FFmpeg Python wrapper
pip install ffmpeg-python

# Pillow for thumbnails
pip install Pillow
```

**System Dependencies:**
```bash
# FFmpeg (Required for audio extraction)
# Ubuntu/Debian:
sudo apt update
sudo apt install ffmpeg

# macOS:
brew install ffmpeg

# Windows:
# Download from https://ffmpeg.org/download.html
```

### AI/ML Stack

#### Speech-to-Text (Transcription)

**Option 1: OpenAI Whisper (Local - Free)**
```bash
pip install openai-whisper
# Requires: torch, numpy

# Models: tiny, base, small, medium, large
# Recommended: medium (balanced accuracy/speed)
```

**Option 2: Gemini 1.5 Flash (API - Multimodal)**
```bash
pip install google-generativeai
```

**Option 3: OpenAI Whisper API (Paid)**
```bash
pip install openai
```

#### LLM for Analysis & Generation

**Option 1: Google Gemini (Recommended)**
```bash
pip install google-generativeai

# Pricing (as of Dec 2024):
# - Gemini 1.5 Flash: $0.075/1M tokens input, $0.30/1M output
# - Gemini 1.5 Pro: $1.25/1M tokens input, $5.00/1M output
```

**Option 2: OpenAI GPT-4**
```bash
pip install openai

# Pricing:
# - GPT-4o: $2.50/1M tokens input, $10.00/1M output
```

**Configuration:**
```python
# config.py
import os
from dotenv import load_dotenv

load_dotenv()

# AI Configuration
GEMINI_API_KEY = os.getenv("GEMINI_API_KEY")
OPENAI_API_KEY = os.getenv("OPENAI_API_KEY")

# Model selection
TRANSCRIPTION_MODEL = "whisper"  # or "gemini" or "openai"
ANALYSIS_MODEL = "gemini-1.5-flash"
```

### Database & Storage

#### Database
```bash
# PostgreSQL with async support
pip install asyncpg sqlalchemy[asyncio] alembic

# Or SQLite for MVP
# (Built-in with Python)
```

#### File Storage

**Local Storage (MVP):**
```python
# Built-in: os, shutil
import os
from pathlib import Path
```

**Cloud Storage (Production):**
```bash
# AWS S3
pip install boto3

# Google Cloud Storage
pip install google-cloud-storage

# Cloudflare R2 (S3-compatible, cheaper)
pip install boto3  # Use S3 API
```

### Caching
```bash
# Redis for caching & job queue
pip install redis aioredis

# Or in-memory cache for MVP
from functools import lru_cache
```

### Background Jobs
```bash
# Celery (Full-featured)
pip install celery[redis]

# Or Dramatiq (Simpler)
pip install dramatiq[redis]

# Or FastAPI Background Tasks (Simple, built-in)
# No installation needed
```

### API Documentation
```bash
# FastAPI has built-in Swagger UI
# Auto-generated at /docs

# Additional: ReDoc
# Auto-generated at /redoc
```

---

## 🔧 Development Tools

### Code Quality

#### Frontend
```bash
# ESLint + Prettier
npm install -D eslint prettier eslint-config-prettier
npm install -D @typescript-eslint/parser @typescript-eslint/eslint-plugin

# Husky (Git hooks)
npm install -D husky lint-staged
```

#### Backend
```bash
# Black (Code formatter)
pip install black

# Flake8 (Linter)
pip install flake8

# MyPy (Type checker)
pip install mypy

# isort (Import sorting)
pip install isort
```

### Testing

#### Frontend
```bash
# Jest + React Testing Library
npm install -D jest @testing-library/react @testing-library/jest-dom

# Playwright (E2E testing)
npm install -D @playwright/test
```

#### Backend
```bash
# Pytest
pip install pytest pytest-asyncio pytest-cov

# HTTPx for API testing
pip install httpx
```

### Environment Management
```bash
# Frontend: .env.local
npm install dotenv

# Backend: python-dotenv
pip install python-dotenv
```

---

## 🚀 Deployment Stack

### Frontend Hosting
**Option 1: Vercel (Recommended for Next.js)**
- Zero-config deployment
- Auto-scaling
- Edge functions
- Free tier: Hobby projects

**Option 2: Netlify**
- Similar to Vercel
- Good for static sites

**Option 3: AWS Amplify / Google Cloud Run**
- More control
- Requires configuration

### Backend Hosting
**Option 1: Railway / Render (Easy)**
```yaml
# railway.json / render.yaml
services:
  - type: web
    name: viralvideoai-api
    runtime: python
    buildCommand: pip install -r requirements.txt
    startCommand: uvicorn main:app --host 0.0.0.0 --port $PORT
```

**Option 2: Google Cloud Run (Scalable)**
```dockerfile
# Dockerfile
FROM python:3.11-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8080"]
```

**Option 3: AWS EC2 / DigitalOcean (Full control)**
- Requires DevOps setup
- Nginx + Gunicorn/Uvicorn
- PM2 for process management

### Database Hosting
- **PostgreSQL:** Supabase, Railway, Neon
- **Redis:** Redis Cloud, Upstash
- **File Storage:** AWS S3, Cloudflare R2, Google Cloud Storage

### CDN
- **Cloudflare:** Free tier with CDN + DDoS protection
- **AWS CloudFront:** Integrated with S3
- **Vercel Edge Network:** Built-in for frontend

---

## 📦 Project Structure

```
viralvideoai/
├── frontend/                 # Next.js app
│   ├── src/
│   │   ├── app/             # App router (Next.js 14)
│   │   │   ├── page.tsx
│   │   │   ├── dashboard/
│   │   │   └── api/         # API routes
│   │   ├── components/      # React components
│   │   │   ├── ui/          # Shadcn components
│   │   │   └── features/    # Feature components
│   │   ├── stores/          # Zustand stores
│   │   ├── lib/             # Utilities
│   │   └── styles/          # Global styles
│   ├── public/              # Static assets
│   ├── tailwind.config.js
│   ├── tsconfig.json
│   └── package.json
│
├── backend/                  # FastAPI app
│   ├── app/
│   │   ├── main.py          # FastAPI app
│   │   ├── api/             # API routes
│   │   │   ├── video.py
│   │   │   ├── transcribe.py
│   │   │   └── analyze.py
│   │   ├── services/        # Business logic
│   │   │   ├── downloader.py
│   │   │   ├── transcriber.py
│   │   │   └── analyzer.py
│   │   ├── models/          # Database models
│   │   ├── schemas/         # Pydantic schemas
│   │   ├── db/              # Database config
│   │   └── utils/           # Utilities
│   ├── tests/
│   ├── requirements.txt
│   └── .env
│
├── docs/                     # Documentation
│   ├── PRD.md
│   ├── UI.md
│   ├── style.md
│   └── TECH_STACK.md
│
└── README.md
```

---

## 🔐 Security Considerations

### API Keys Management
```bash
# Never commit .env files
# Use environment variables

# Frontend (.env.local)
NEXT_PUBLIC_API_URL=http://localhost:8000
NEXT_PUBLIC_APP_URL=http://localhost:3000

# Backend (.env)
GEMINI_API_KEY=your_key_here
OPENAI_API_KEY=your_key_here
DATABASE_URL=postgresql://user:pass@localhost/db
REDIS_URL=redis://localhost:6379
SECRET_KEY=your_secret_key_here
```

### CORS Configuration
```python
# backend/main.py
from fastapi.middleware.cors import CORSMiddleware

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:3000",
        "https://your-domain.com"
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)
```

### Rate Limiting
```bash
# Install slowapi
pip install slowapi

# In FastAPI:
from slowapi import Limiter, _rate_limit_exceeded_handler
from slowapi.util import get_remote_address

limiter = Limiter(key_func=get_remote_address)
app.state.limiter = limiter
app.add_exception_handler(RateLimitExceeded, _rate_limit_exceeded_handler)

# Use in routes:
@app.post("/api/analyze")
@limiter.limit("10/minute")
async def analyze_video():
    ...
```

---

## 📊 Monitoring & Analytics

### Frontend
```bash
# Vercel Analytics (Built-in on Vercel)
npm install @vercel/analytics

# Google Analytics
npm install react-ga4

# Sentry (Error tracking)
npm install @sentry/nextjs
```

### Backend
```bash
# Sentry
pip install sentry-sdk[fastapi]

# Prometheus metrics
pip install prometheus-client

# Logging
import logging
logging.basicConfig(level=logging.INFO)
```

---

## 💰 Cost Estimation (Monthly - MVP)

### AI/ML Costs
- **Gemini 1.5 Flash:** ~$20-50 (1-5M tokens)
- **Whisper:** Free (self-hosted) or $0.006/min (OpenAI API)

### Infrastructure
- **Vercel:** Free (Hobby tier)
- **Railway/Render:** $5-20 (Starter tier)
- **Database:** $0-15 (Free tier available)
- **Storage:** $1-10 (S3/R2, pay-as-you-go)

**Total MVP Cost:** ~$26-95/month (depending on usage)

---

## 🎯 Performance Targets

### Frontend
- **First Contentful Paint:** < 1.5s
- **Time to Interactive:** < 3s
- **Lighthouse Score:** > 90

### Backend
- **API Response Time:** < 200ms (simple queries)
- **Transcription Time:** < 1min for 10min video
- **Analysis Generation:** < 30s

---

## 🔄 CI/CD Pipeline

### GitHub Actions Example
```yaml
# .github/workflows/deploy.yml
name: Deploy

on:
  push:
    branches: [main]

jobs:
  deploy-frontend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
      - run: npm install
      - run: npm run build
      - run: npm run test
      # Deploy to Vercel automatically

  deploy-backend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-python@v4
      - run: pip install -r requirements.txt
      - run: pytest
      # Deploy to Railway/Render
```

---

**Version:** 1.0  
**Last Updated:** December 2024  
**Created for:** ViralVideoAI Project


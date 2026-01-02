# API Design - ViralVideoAI

## API Overview
RESTful API with FastAPI, supporting async operations and WebSocket for real-time updates.

**Base URL:** `https://api.viralvideoai.com` (Production)  
**Dev URL:** `http://localhost:8000`

---

## 🔐 Authentication

### Auth Header
```http
Authorization: Bearer {access_token}
```

### Auth Endpoints

#### POST /auth/register
Register new user

**Request:**
```json
{
  "email": "user@example.com",
  "password": "SecurePass123!",
  "name": "John Doe"
}
```

**Response:** `201 Created`
```json
{
  "id": "user_123",
  "email": "user@example.com",
  "name": "John Doe",
  "created_at": "2024-12-26T10:00:00Z"
}
```

#### POST /auth/login
User login

**Request:**
```json
{
  "email": "user@example.com",
  "password": "SecurePass123!"
}
```

**Response:** `200 OK`
```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIs...",
  "token_type": "bearer",
  "expires_in": 3600,
  "user": {
    "id": "user_123",
    "email": "user@example.com",
    "name": "John Doe"
  }
}
```

#### POST /auth/refresh
Refresh access token

**Request:**
```json
{
  "refresh_token": "refresh_token_here"
}
```

**Response:** `200 OK`
```json
{
  "access_token": "new_access_token",
  "expires_in": 3600
}
```

---

## 📹 Video Processing

### POST /api/video/download
Download video from URL

**Request:**
```json
{
  "url": "https://www.youtube.com/watch?v=dQw4w9WgXcQ",
  "platform": "youtube"  // Optional: auto-detect if not provided
}
```

**Response:** `202 Accepted`
```json
{
  "job_id": "job_abc123",
  "status": "processing",
  "message": "Video download started",
  "estimated_time": 30  // seconds
}
```

**Status Codes:**
- `202` - Accepted, processing started
- `400` - Invalid URL
- `429` - Rate limit exceeded
- `503` - Service temporarily unavailable

---

### POST /api/video/upload
Upload video file

**Request:** `multipart/form-data`
```
file: video.mp4 (binary)
metadata: {
  "title": "My Video",
  "duration": 120  // optional
}
```

**Response:** `202 Accepted`
```json
{
  "job_id": "job_def456",
  "video_id": "video_789",
  "status": "processing",
  "file_size": 15728640,  // bytes
  "message": "Upload successful, processing started"
}
```

**Limits:**
- Max file size: 500 MB
- Supported formats: mp4, mov, avi, mp3, wav
- Rate limit: 10 uploads per hour

---

### GET /api/video/{video_id}
Get video details

**Response:** `200 OK`
```json
{
  "id": "video_789",
  "title": "My Video",
  "duration": 120,
  "thumbnail_url": "https://cdn.example.com/thumb.jpg",
  "video_url": "https://cdn.example.com/video.mp4",
  "audio_url": "https://cdn.example.com/audio.mp3",
  "platform": "youtube",
  "original_url": "https://youtube.com/watch?v=...",
  "created_at": "2024-12-26T10:00:00Z",
  "status": "completed",
  "metadata": {
    "resolution": "1920x1080",
    "fps": 30,
    "bitrate": "2500k"
  }
}
```

---

### DELETE /api/video/{video_id}
Delete video and associated data

**Response:** `204 No Content`

---

## 📝 Transcription

### POST /api/transcribe
Transcribe audio/video

**Request:**
```json
{
  "video_id": "video_789",
  "language": "vi",  // Optional: auto-detect if not provided
  "model": "medium"  // tiny, base, small, medium, large
}
```

**Response:** `202 Accepted`
```json
{
  "job_id": "job_ghi789",
  "status": "processing",
  "estimated_time": 60  // seconds
}
```

---

### GET /api/transcribe/{job_id}
Get transcription result

**Response:** `200 OK`
```json
{
  "job_id": "job_ghi789",
  "video_id": "video_789",
  "status": "completed",
  "language": "vi",
  "transcript": {
    "full_text": "Xin chào mọi người...",
    "segments": [
      {
        "id": 0,
        "start": 0.0,
        "end": 3.5,
        "text": "Xin chào mọi người",
        "timestamp": "00:00"
      },
      {
        "id": 1,
        "start": 3.5,
        "end": 8.2,
        "text": "Hôm nay tôi sẽ chia sẻ...",
        "timestamp": "00:03"
      }
    ],
    "word_count": 250,
    "duration": 120
  },
  "confidence": 0.95,
  "processing_time": 45  // seconds
}
```

**Status Values:**
- `pending` - Waiting in queue
- `processing` - Currently transcribing
- `completed` - Done
- `failed` - Error occurred

---

### PUT /api/transcribe/{video_id}
Update transcript (user edits)

**Request:**
```json
{
  "segments": [
    {
      "id": 0,
      "start": 0.0,
      "end": 3.5,
      "text": "Xin chào mọi người (edited)"
    }
  ]
}
```

**Response:** `200 OK`
```json
{
  "video_id": "video_789",
  "updated": true,
  "updated_at": "2024-12-26T10:05:00Z"
}
```

---

## 🤖 AI Analysis

### POST /api/analyze
Analyze video content

**Request:**
```json
{
  "video_id": "video_789",
  "transcript_id": "transcript_123",
  "analysis_type": "full",  // full, summary_only, structure_only
  "options": {
    "include_retention_points": true,
    "tone_detection": true
  }
}
```

**Response:** `202 Accepted`
```json
{
  "job_id": "job_jkl012",
  "status": "processing",
  "estimated_time": 20
}
```

---

### GET /api/analyze/{job_id}
Get analysis result

**Response:** `200 OK`
```json
{
  "job_id": "job_jkl012",
  "video_id": "video_789",
  "status": "completed",
  "analysis": {
    "summary": "Video này nói về cách tạo nội dung viral trên TikTok...",
    "structure": {
      "hook": {
        "timestamp": "00:05",
        "start": 0.0,
        "end": 5.0,
        "description": "Câu hỏi gây tò mò: 'Bạn có biết...'",
        "effectiveness": "high"
      },
      "body": {
        "timestamp": "00:15",
        "start": 5.0,
        "end": 105.0,
        "description": "Chia sẻ 5 tips với ví dụ cụ thể",
        "key_points": [
          "Tip 1: Hook trong 3 giây đầu",
          "Tip 2: Sử dụng trending sounds",
          "Tip 3: Call-to-action rõ ràng"
        ]
      },
      "cta": {
        "timestamp": "01:45",
        "start": 105.0,
        "end": 120.0,
        "description": "Kêu gọi follow và comment",
        "type": "engagement"
      }
    },
    "tone_and_mood": [
      "Energetic",
      "Friendly",
      "Professional",
      "Motivating"
    ],
    "retention_points": [
      {
        "timestamp": "00:03",
        "start": 3.0,
        "description": "Pattern interrupt với câu hỏi",
        "engagement_type": "curiosity"
      },
      {
        "timestamp": "00:30",
        "start": 30.0,
        "description": "Reveal surprising statistic",
        "engagement_type": "surprise"
      },
      {
        "timestamp": "01:15",
        "start": 75.0,
        "description": "Before/After comparison",
        "engagement_type": "proof"
      }
    ],
    "keywords": [
      "viral",
      "TikTok",
      "content creation",
      "social media"
    ],
    "target_audience": "Content creators, 18-35 age group",
    "estimated_engagement": "high"
  },
  "tokens_used": 1500,
  "processing_time": 18
}
```

---

## ✍️ Script Generation

### POST /api/generate-script
Generate script variants

**Request:**
```json
{
  "video_id": "video_789",
  "analysis_id": "analysis_456",
  "variants": [
    "debate",
    "educational",
    "storytelling",
    "how-to",
    "entertainment"
  ],
  "options": {
    "target_length": 60,  // seconds
    "language": "vi",
    "include_headlines": true,
    "include_captions": true,
    "include_visual_cues": true
  }
}
```

**Response:** `202 Accepted`
```json
{
  "job_id": "job_mno345",
  "status": "processing",
  "estimated_time": 30
}
```

---

### GET /api/generate-script/{job_id}
Get generated scripts

**Response:** `200 OK`
```json
{
  "job_id": "job_mno345",
  "video_id": "video_789",
  "status": "completed",
  "scripts": [
    {
      "id": "script_001",
      "variant": "debate",
      "title": "Kịch bản Tranh luận",
      "content": "[00:00] Mọi người thường nghĩ rằng...\n[00:05] NHƯNG sự thật là...\n[00:15] Hãy cùng xem 3 lý do tại sao...",
      "metadata": {
        "word_count": 150,
        "estimated_duration": 65,
        "reading_pace": "normal"
      },
      "headlines": [
        "Sự thật về TikTok mà KHÔNG AI nói với bạn!",
        "Tôi đã TỐN 10 triệu để học được điều này",
        "DỪNG làm theo cách này ngay!"
      ],
      "captions": [
        "🔥 Đừng bỏ lỡ thông tin này! Tôi đã thử và kết quả KHÔNG thể tin được 😱 #viral #tiktok #contentcreator",
        "99% người làm SAI điều này! Xem đến hết để biết cách ĐÚNG 👇 #tiktokgrowth #socialmedia"
      ],
      "visual_cues": [
        {
          "scene": 1,
          "timestamp": "00:00-00:05",
          "description": "Close-up, talking head, dramatic lighting",
          "b_roll_suggestion": "Stock footage của trending TikTok videos",
          "text_overlay": "Bạn có biết...",
          "duration": "5s"
        },
        {
          "scene": 2,
          "timestamp": "00:05-00:20",
          "description": "Screen recording showing TikTok app",
          "b_roll_suggestion": "Screen recording demo",
          "text_overlay": "3 Tips Quan Trọng",
          "duration": "15s"
        },
        {
          "scene": 3,
          "timestamp": "00:20-00:45",
          "description": "Split screen: before/after comparison",
          "b_roll_suggestion": "Before/After examples",
          "text_overlay": "Kết quả sau 7 ngày",
          "duration": "25s"
        }
      ]
    },
    {
      "id": "script_002",
      "variant": "educational",
      "title": "Kịch bản Giáo dục",
      "content": "[00:00] Chào mọi người! Hôm nay mình sẽ hướng dẫn...\n[00:05] Bước 1: Đầu tiên bạn cần...",
      "metadata": {
        "word_count": 160,
        "estimated_duration": 68
      },
      "headlines": [
        "Hướng dẫn TikTok từ A-Z cho người mới",
        "5 bước để video đầu tiên đạt 100K views",
        "Tutorial: Viral trên TikTok trong 7 ngày"
      ],
      "captions": [
        "📚 Tutorial chi tiết từ A-Z! Save lại để xem sau nhé 🔖 #tutorial #howto #tiktok",
        "Bạn mới bắt đầu? Video này dành cho BẠN! 👆 #beginner #tiktokgrowth"
      ],
      "visual_cues": [
        {
          "scene": 1,
          "timestamp": "00:00-00:10",
          "description": "Intro với text overlay steps",
          "b_roll_suggestion": "Animated checklist",
          "text_overlay": "5 Bước Để Viral",
          "duration": "10s"
        }
      ]
    }
  ],
  "tokens_used": 3500,
  "processing_time": 25
}
```

---

### POST /api/script/{script_id}/edit
Save edited script

**Request:**
```json
{
  "content": "Updated script content...",
  "metadata": {
    "edited_by": "user",
    "edit_notes": "Adjusted tone and pacing"
  }
}
```

**Response:** `200 OK`
```json
{
  "script_id": "script_001",
  "version": 2,
  "updated_at": "2024-12-26T10:20:00Z"
}
```

---

## 📤 Export

### POST /api/export
Export content

**Request:**
```json
{
  "video_id": "video_789",
  "export_type": "markdown",  // markdown, pdf, json
  "include": {
    "transcript": true,
    "analysis": true,
    "scripts": ["script_001", "script_002"],
    "metadata": true
  },
  "options": {
    "include_timestamps": true,
    "format_style": "clean"  // clean, detailed, presentation
  }
}
```

**Response:** `200 OK`
```json
{
  "export_id": "export_xyz",
  "download_url": "https://cdn.example.com/exports/export_xyz.md",
  "expires_at": "2024-12-27T10:00:00Z",  // 24 hours
  "file_size": 15234,  // bytes
  "format": "markdown"
}
```

---

### GET /api/export/{export_id}/download
Download exported file

**Response:** `200 OK` with file stream

**Headers:**
```
Content-Type: application/octet-stream
Content-Disposition: attachment; filename="viralvideoai-export.md"
```

---

## 📊 User & History

### GET /api/user/profile
Get user profile

**Response:** `200 OK`
```json
{
  "id": "user_123",
  "email": "user@example.com",
  "name": "John Doe",
  "avatar_url": "https://cdn.example.com/avatar.jpg",
  "created_at": "2024-01-01T00:00:00Z",
  "subscription": {
    "plan": "free",  // free, pro, enterprise
    "videos_processed": 5,
    "videos_limit": 10,
    "expires_at": null
  },
  "usage_stats": {
    "total_videos": 5,
    "total_scripts_generated": 15,
    "total_tokens_used": 50000
  }
}
```

---

### GET /api/user/history
Get video processing history

**Query Parameters:**
- `page` (default: 1)
- `limit` (default: 20, max: 100)
- `sort` (created_at, title)
- `order` (asc, desc)

**Response:** `200 OK`
```json
{
  "page": 1,
  "limit": 20,
  "total": 45,
  "total_pages": 3,
  "items": [
    {
      "id": "video_789",
      "title": "My Video",
      "thumbnail_url": "https://cdn.example.com/thumb.jpg",
      "duration": 120,
      "status": "completed",
      "created_at": "2024-12-26T10:00:00Z",
      "has_transcript": true,
      "has_analysis": true,
      "script_count": 5
    }
  ]
}
```

---

### DELETE /api/user/history/{video_id}
Delete video from history

**Response:** `204 No Content`

---

## 🔄 Job Status (WebSocket)

### WS /ws/job/{job_id}
Real-time job status updates

**Connect:**
```javascript
const ws = new WebSocket('wss://api.viralvideoai.com/ws/job/job_abc123')

ws.onmessage = (event) => {
  const data = JSON.parse(event.data)
  console.log(data)
}
```

**Message Types:**

#### Progress Update
```json
{
  "type": "progress",
  "job_id": "job_abc123",
  "status": "processing",
  "progress": 45,  // 0-100
  "message": "Extracting audio...",
  "eta": 30  // seconds remaining
}
```

#### Completion
```json
{
  "type": "completed",
  "job_id": "job_abc123",
  "status": "completed",
  "result_url": "/api/transcribe/job_abc123",
  "processing_time": 45
}
```

#### Error
```json
{
  "type": "error",
  "job_id": "job_abc123",
  "status": "failed",
  "error": {
    "code": "TRANSCRIPTION_FAILED",
    "message": "Unable to transcribe audio",
    "details": "Language not supported"
  }
}
```

---

## 🚨 Error Responses

### Standard Error Format
```json
{
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable error message",
    "details": "Additional context or debug info",
    "timestamp": "2024-12-26T10:00:00Z",
    "request_id": "req_abc123"
  }
}
```

### Common Error Codes

| Code | HTTP Status | Description |
|------|-------------|-------------|
| `INVALID_URL` | 400 | URL format is invalid |
| `UNSUPPORTED_PLATFORM` | 400 | Platform not supported |
| `FILE_TOO_LARGE` | 413 | File exceeds size limit |
| `INVALID_FORMAT` | 400 | File format not supported |
| `RATE_LIMIT_EXCEEDED` | 429 | Too many requests |
| `UNAUTHORIZED` | 401 | Authentication required |
| `FORBIDDEN` | 403 | Access denied |
| `NOT_FOUND` | 404 | Resource not found |
| `PROCESSING_FAILED` | 500 | Internal processing error |
| `SERVICE_UNAVAILABLE` | 503 | Service temporarily down |
| `QUOTA_EXCEEDED` | 402 | Plan limit reached |

---

## 📈 Rate Limits

### Free Tier
- 10 videos per day
- 100 API requests per hour
- 1 concurrent job

### Pro Tier
- 100 videos per day
- 1000 API requests per hour
- 5 concurrent jobs

### Rate Limit Headers
```http
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 95
X-RateLimit-Reset: 1640527200
```

### Rate Limit Response
```json
{
  "error": {
    "code": "RATE_LIMIT_EXCEEDED",
    "message": "Rate limit exceeded",
    "details": "Try again in 3600 seconds",
    "retry_after": 3600
  }
}
```

---

## 🧪 Testing

### Health Check
```http
GET /health

Response: 200 OK
{
  "status": "healthy",
  "version": "1.0.0",
  "services": {
    "database": "up",
    "redis": "up",
    "storage": "up"
  },
  "timestamp": "2024-12-26T10:00:00Z"
}
```

### Test Endpoints (Dev only)
```http
POST /dev/test-download
POST /dev/test-transcribe
POST /dev/test-analyze
```

---

## 📚 SDKs & Client Libraries

### JavaScript/TypeScript
```typescript
import { ViralVideoAI } from '@viralvideoai/sdk'

const client = new ViralVideoAI({
  apiKey: 'your_api_key'
})

// Download and process video
const result = await client.video.downloadAndProcess({
  url: 'https://youtube.com/watch?v=...'
})

// Get transcript
const transcript = await client.transcribe.get(result.videoId)

// Generate scripts
const scripts = await client.script.generate({
  videoId: result.videoId,
  variants: ['debate', 'educational']
})
```

### Python
```python
from viralvideoai import Client

client = Client(api_key='your_api_key')

# Download video
video = client.video.download(url='https://youtube.com/watch?v=...')

# Transcribe
transcript = client.transcribe.create(video_id=video.id)

# Analyze
analysis = client.analyze.create(
    video_id=video.id,
    transcript_id=transcript.id
)

# Generate scripts
scripts = client.script.generate(
    video_id=video.id,
    variants=['debate', 'educational']
)
```

---

## 🔗 Webhooks (Future)

### POST /api/webhooks/register
Register webhook endpoint

**Request:**
```json
{
  "url": "https://your-app.com/webhook",
  "events": [
    "video.completed",
    "transcribe.completed",
    "analyze.completed",
    "script.generated"
  ],
  "secret": "your_webhook_secret"
}
```

**Webhook Payload:**
```json
{
  "event": "transcribe.completed",
  "timestamp": "2024-12-26T10:00:00Z",
  "data": {
    "job_id": "job_abc123",
    "video_id": "video_789",
    "status": "completed"
  },
  "signature": "sha256_signature"
}
```

---

**API Version:** v1  
**Last Updated:** December 2024  
**Documentation:** https://docs.viralvideoai.com  
**Status Page:** https://status.viralvideoai.com


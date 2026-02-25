# terrain.tv Phase 1 MVP - Revised Scope (with Lovable)

**Date:** 2026-02-25
**Change:** Integrated Lovable for frontend (time & quality optimization)

---

## What Changed

### Frontend Development
**Before:** Build Next.js app from scratch (4-6 weeks)
**After:** Design in Lovable, generate + deploy (1-2 weeks)

**Time saved:** 3-4 weeks ✅

---

## Revised Timeline

### Week 1-2: Backend Foundation + Lovable Setup
- ✅ Database schema (PostgreSQL)
- ✅ Node.js + Express server
- ✅ API endpoints skeleton
- ✅ Start Lovable project (you design UI)

### Week 3-4: Video Ingest + Lovable Integration
- ✅ YouTube RSS worker
- ✅ Rumble RSS worker
- ✅ BitChute RSS worker
- ✅ Lovable → API integration complete
- ✅ Search + filter endpoints

### Week 5: Transcription Pipeline
- ✅ Caption fetching (YouTube/Rumble)
- ✅ Whisper setup + queueing
- ✅ Transcript storage & indexing

### Week 6: Testing + Polish
- ✅ End-to-end testing (ingest → display)
- ✅ Lovable UI refinement
- ✅ Performance optimization

### Week 7: Deployment
- ✅ Hetzner VPS setup
- ✅ Coolify configuration
- ✅ Docker + SSL
- ✅ Launch to production

**Total: 7 weeks (Feb 24 - Apr 13)**
*Previously: 8-9 weeks*

---

## What I Build (Backend)

### Database
- [ ] PostgreSQL schema (videos, channels, transcripts)
- [ ] Full-text search indexes
- [ ] Migration scripts

### API Endpoints
- [ ] GET /api/videos (list with pagination)
- [ ] GET /api/videos/:id (detail)
- [ ] GET /api/search (full-text search)
- [ ] GET /api/channels
- [ ] GET /api/transcripts/:id
- [ ] Error handling, validation, rate limiting

### Workers
- [ ] RSS feed parsers (YouTube, Rumble, BitChute)
- [ ] Hourly ingest scheduler
- [ ] Whisper transcription queue
- [ ] De-duplication logic
- [ ] Retry + error handling

### Infrastructure
- [ ] Express.js server setup
- [ ] Redis cache
- [ ] Node.js + PostgreSQL Docker config
- [ ] Hetzner VPS provisioning
- [ ] Coolify + SSL setup

---

## What You Design (Frontend - Lovable)

### Pages
- [ ] Home (hero + featured videos)
- [ ] Browse (video grid + filters)
- [ ] Video Detail (player + transcript)
- [ ] Search Results
- [ ] About

### Components
- [ ] Video card
- [ ] Video player
- [ ] Transcript panel
- [ ] Search bar
- [ ] Filter sidebar

**You control:** Look, feel, UX flow, branding
**I control:** Data flow, API integration, backend logic

---

## API Contract (Frontend ↔ Backend)

### GET /api/videos
```json
{
  "data": [
    {
      "id": 123,
      "title": "...",
      "channel_name": "...",
      "thumbnail_url": "...",
      "duration_seconds": 3600,
      "published_at": "2026-02-20T10:00:00Z"
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 500
  }
}
```

### GET /api/search?q=terrain
```json
{
  "results": [
    {
      "id": 123,
      "title": "...",
      "snippet": "...relevant excerpt...",
      "relevance_score": 0.95
    }
  ],
  "total": 45
}
```

### GET /api/videos/:id
```json
{
  "id": 123,
  "title": "...",
  "channel_name": "...",
  "description": "...",
  "video_url": "...",
  "thumbnail_url": "...",
  "transcript": "[full text...]",
  "published_at": "2026-02-20T10:00:00Z"
}
```

---

## Key Advantages of This Approach

1. **Speed:** Lovable cuts frontend time by 50-70%
2. **Beauty:** Lovable generates polished UI automatically
3. **Control:** You own the design process, I own the data layer
4. **Flexibility:** Can iterate on UI without touching backend
5. **Scalability:** Backend designed for growth from day 1
6. **Independence:** No vendor lock-in, full code ownership

---

## Success Metrics

**MVP Launch (Week 7):**
- ✅ 500+ videos indexed
- ✅ 100% transcript coverage
- ✅ Sub-second search response
- ✅ Beautiful, responsive UI
- ✅ Stable on Hetzner
- ✅ Ready for users

**Beyond MVP (Phase 2):**
- Knowledge base + RAG
- External content sources
- Semantic search

---

## Next Steps

1. **Today:** You set up Lovable account
2. **Tomorrow:** I give you detailed UI prompt
3. **This week:** You iterate UI in Lovable
4. **This week:** I start building Node.js backend
5. **Week 2:** Connect frontend → backend
6. **Weeks 3-7:** Build out features, test, deploy

---

*Revised by Merlin | 2026-02-25 00:15 PST*
*Integrated Lovable frontend to compress timeline from 8-9 weeks → 7 weeks*

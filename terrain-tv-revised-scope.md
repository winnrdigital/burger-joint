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

## Launch Event: Festival Premier (April 26, 2026)

**Context:** Premiering alongside Jennifer's Awaken Ashram platform at the same event.

**Shared Audience:** Health freedom, sovereignty, terrain theory enthusiasts
**Cross-Promotion:** Natural organic fit between platforms
**Timeline Buffer:** 7 weeks to build MVP = 2 weeks wiggle room before event

---

## Revised Week-by-Week with Festival Target

### Weeks 1-2 (Feb 25 - Mar 10): UI Design Sprint
- **You:** Set up Lovable, iterate on UI design (fast feedback loops)
- **Me:** Build database schema, API skeleton, authentication

### Weeks 3-4 (Mar 11 - Mar 24): Core Features
- **You:** Final UI polish in Lovable
- **Me:** YouTube RSS worker, Rumble/BitChute RSS workers

### Weeks 5-6 (Mar 25 - Apr 7): Integration & Transcription
- **You:** Refine responsive design, test on mobile
- **Me:** Whisper pipeline, transcript indexing, search optimization

### Week 7 (Apr 8 - Apr 15): Testing & Performance
- **Both:** End-to-end testing, bug fixes, performance optimization
- **Result:** API stable, frontend responsive, search fast

### Weeks 8-9 (Apr 16 - Apr 26): Polish & Festival Prep
- **Soft launch:** April 16 (internal beta, gather feedback)
- **Polish:** Apr 16-22 (fix bugs, optimize, design refinement)
- **Festival prep:** Apr 23-26 (demo materials, marketing copy, screenshots)
- **🎉 Public Premiere:** April 26 at festival (alongside Awaken Ashram)

---

## Success at Festival

**Demo Requirements:**
- ✅ 500+ videos indexed and searchable
- ✅ Beautiful, responsive UI (no janky animations)
- ✅ Fast search (<500ms response)
- ✅ Transcripts visible alongside videos
- ✅ Mobile-friendly (people will view on phones)
- ✅ Memorable tagline + one-liner pitch

**Lovable Advantage:** You can refine design all the way until April 26. No frontend code to rewrite, just prompt adjustments. 4 extra days of wiggle room!

---

## Next Steps

1. **This week:** You set up Lovable account
2. **Tomorrow:** I give you detailed UI prompt (from OpenClaw)
3. **Weeks 1-2:** You iterate UI in Lovable (fast design feedback loops)
4. **Weeks 1-7:** I build backend in parallel
5. **Week 7:** Connect → test → launch
6. **Apr 26:** Festival premiere 🎉

---

*Revised by Merlin | 2026-02-25 00:15 PST*
*Integrated Lovable frontend to compress timeline from 8-9 weeks → 7 weeks*

# terraintv.com — Project Roadmap

_Last updated: 2026-02-21_

---

## Phase 0: Infrastructure Setup
**Goal:** Everything running before a single line of app code is written.

### Tasks
- [ ] Provision Hetzner server (recommended: CX43 — 8 vCPU, 16GB RAM to start)
- [ ] Install Coolify on server
- [ ] Point terraintv.com domain to server
- [ ] Set up SSL (Coolify handles this automatically via Let's Encrypt)
- [ ] Configure PostgreSQL database (via Coolify)
- [ ] Install BTCPay Server (via Coolify one-click)
- [ ] Set up Resend account + verify sending domain
- [ ] Install Listmonk (via Coolify)
- [ ] Set up automated backups on Hetzner (20% of server cost/mo)
- [ ] Set up manual snapshot workflow (before any major deploy)

**Exit criteria:** Server live, domain resolving, databases running, email sending verified.

---

## Phase 1: Core Video Platform (Free Tier MVP)
**Goal:** A clean, working video site pulling from YouTube, Rumble, and BitChute. Searchable, browsable, free.

### Database Schema
- `channels` — platform, channel ID, name, active/inactive, auto-approve toggle
- `videos` — title, description, thumbnail, embed URL, source platform, channel ID, publish date, indexed_at
- `users` — email, password hash, plan (free/paid), created_at

### Build Tasks
- [ ] Scaffold custom CMS with Claude Code (Next.js recommended)
- [ ] Build channel management admin panel (add/remove channels, toggle auto-approve)
- [ ] Build RSS ingest cron job (runs hourly — fetches new videos from all active channels)
  - YouTube: RSS feed + optional Data API v3 for richer metadata
  - Rumble: RSS feed
  - BitChute: RSS feed (`bitchute.com/feeds/rss/channel/CHANNEL_ID/`)
- [ ] Per-platform embed code generator (template per source)
- [ ] Video approval queue (hold for review OR auto-publish per channel setting)
- [ ] Public video listing page (clean, minimal UI)
- [ ] Individual video page (embed + title + description + channel info)
- [ ] Browse by channel / platform filter
- [ ] PostgreSQL full-text search (title + description + channel name)
- [ ] Search results page
- [ ] User registration + login (NextAuth.js)
- [ ] Free user dashboard (account info, saved videos, subscription status)
- [ ] Responsive design (mobile-first)

**Exit criteria:** Site is live, videos auto-populating from at least 5 channels across platforms, search works, users can register.

---

## Phase 2: Monetization & Email
**Goal:** Revenue infrastructure in place. Users can subscribe, pay, and get managed via email.

### Tasks
- [ ] Stripe integration (subscription plans — monthly + annual)
- [ ] BTCPay Server integration (Bitcoin subscription — manual renewal flow)
- [ ] Subscription plan gating (free vs paid access logic)
- [ ] Paid user dashboard (plan details, renewal date, manage/cancel, payment history)
- [ ] Subscription confirmation emails via Resend
- [ ] Renewal reminder emails via Resend
- [ ] Password reset + welcome emails via Resend
- [ ] Listmonk integration:
  - Auto-add new registrations to Listmonk subscriber list
  - Email capture forms (homepage + footer)
  - Welcome sequence (onboarding funnel)
  - Newsletter/update campaigns for terrain content
- [ ] Upgrade prompt for free users (tasteful CTA to paid LLM tier)
- [ ] Cancellation flow + offboarding email

**Exit criteria:** Users can subscribe via card or Bitcoin, emails fire correctly, Listmonk list is growing.

---

## Phase 3: LLM / AI Tier (Paid Feature)
**Goal:** The terrain theory AI assistant — trained on video transcripts, books, blogs, and curated sources.

### Infrastructure
- [ ] Upgrade Hetzner server for LLM (recommend GPU-capable or high RAM dedicated box — 32GB+ RAM)
- [ ] Install Ollama (local LLM runtime)
- [ ] Choose base model (Llama 3, Mistral, or similar open-weight model)
- [ ] Set up vector database (ChromaDB or Qdrant via Coolify)

### Data Pipeline
- [ ] Whisper transcription worker (background job — processes video audio queue)
  - faster-whisper for speed
  - Runs on new video ingest + backfills existing library
- [ ] Transcript chunking + embedding pipeline (chunks → vector DB)
- [ ] Web scraper / indexer for whale.to and other approved sources
- [ ] Book/PDF ingestion pipeline (upload → parse → chunk → embed)
- [ ] Blog RSS indexer (approved terrain/alt health blogs)
- [ ] Substack RSS indexer (approved terrain/alt health Substacks)

### LLM Interface
- [ ] RAG pipeline (user query → vector search → context injection → Ollama response)
- [ ] Paid-tier AI chat UI (clean, simple — like a focused research assistant)
- [ ] Source citations in responses (links back to videos/articles it used)
- [ ] Conversation history (per user session)
- [ ] Paywall enforcement (LLM UI only accessible to paid subscribers)

**Exit criteria:** Paid users can ask terrain theory questions and get grounded, cited answers from the content library.

---

## Phase 4: Polish, Growth & Scale
**Goal:** Tighten everything up, improve discovery, grow the audience.

### Tasks
- [ ] SEO optimization (meta tags, sitemaps, structured data for videos)
- [ ] Admin analytics dashboard (video views, top searches, user signups, revenue)
- [ ] Channel suggestion system (users can submit channels for review)
- [ ] Keyword/topic tagging on videos (manual or AI-assisted)
- [ ] Tag-based browsing + filtering
- [ ] MeiliSearch upgrade (if search UX needs improvement — instant results, typo tolerance, facets)
- [ ] Social sharing cards (Open Graph thumbnails per video)
- [ ] Performance audit + caching layer (Redis for frequent queries)
- [ ] terrain.tv domain acquisition (when budget allows)
- [ ] Affiliate link management (track, manage, rotate affiliate links)

---

## Tech Stack Summary

| Layer | Tool | Notes |
|---|---|---|
| Hosting | Hetzner (CX43 to start) | Upgrade for LLM phase |
| Deployment | Coolify | Self-hosted PaaS |
| Frontend/CMS | Next.js (custom) | Vibe coded via Claude Code |
| Database | PostgreSQL | Via Coolify |
| Search | PostgreSQL FTS → MeiliSearch | Start simple, upgrade later |
| Video ingest | RSS cron worker | YT + Rumble + BitChute |
| Auth | NextAuth.js | |
| LLM runtime | Ollama | Phase 3 |
| Transcription | faster-whisper | Phase 3 |
| Vector DB | ChromaDB or Qdrant | Phase 3 |
| Transactional email | Resend | Free tier |
| CRM/Newsletter | Listmonk | Self-hosted |
| Card payments | Stripe | Subscription billing |
| Bitcoin payments | BTCPay Server | Self-hosted, no fees |

---

## Estimated Timeline

| Phase | Estimated Duration |
|---|---|
| Phase 0: Infrastructure | 1–2 days |
| Phase 1: Video MVP | 3–5 weeks |
| Phase 2: Monetization | 2–3 weeks |
| Phase 3: LLM Tier | 4–8 weeks |
| Phase 4: Polish | Ongoing |

_Timelines assume vibe coding sessions with Claude Code — can compress significantly with focused effort._

---

## Merch Store (Phase 2 Add-On)
- Separate Shopify store at `shop.terraintv.com`
- Print-on-demand via Printify (cheaper margins) or Printful (better branding)
- Start with t-shirts only
- Shopify Starter plan ($5/mo) with embedded buy buttons — upgrade to Basic when volume warrants
- Paid subscriber discount: show discount code in dashboard + include in welcome email (Resend)
- No complex cross-platform integration needed

## Future Considerations
- terrain.tv domain (when acquisition makes sense)
- Mobile app (React Native — same API)
- Community features (comments, user playlists, channel follows)
- Podcast/audio content support (not just video)
- Multi-language support

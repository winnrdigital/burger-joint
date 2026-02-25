# terrain.tv Project Notes

## Domain
- **terraintv.com** — currently owned
- **terrain.tv** — aspirational, expensive, future goal

## Vision
A fully curated terrain theory / alternative health video platform.

### Phase 1 — Free Video Hub
- Embed videos from YouTube, Rumble, etc.
- Clean, simple UI
- Free to view and search
- Focus on terrain theory and related alternative health/science content

### Phase 2 — Custom LLM (Subscription)
- LLM trained/grounded on:
  - Transcripts from embedded videos
  - Sites like whale.to
  - Books and blogs (terrain theory, alt health, etc.)
- Offered at a subscription price
- Essentially a sovereign, niche AI for terrain theory researchers

### Revenue Model
- Free video hub (audience building, SEO)
- LLM subscription (primary monetization)
- Affiliate links (passive revenue)

## User System
- User registration + login (NextAuth.js or similar)
- Subscription dashboard (free + paid tier views)
- Plan status, renewal date, manage/cancel

## Email & CRM
- **Transactional SMTP:** Resend (3k/mo free, great deliverability)
- **CRM/Email marketing:** Listmonk (self-hosted on Hetzner, open-source, free, fully sovereign)
- Email capture on signup → funnel sequences
- SMTP for subscription confirmations, renewals, password resets

## Payments
- **Stripe** — card/subscription billing (free tier upgrades, subscription management)
- **BTCPay Server** — Bitcoin only, self-hosted on Hetzner, no middleman, no fees
- No other crypto (Mike's preference — Bitcoin only)

## Open Questions / Decisions
- Video transcription pipeline? (key for LLM data)
- How to index whale.to and other sources (RAG approach likely)
- Hosting/infrastructure for the LLM component

## Stack Direction

- **Front-end/CMS:** Custom build (NOT WordPress) — vibe coded with Claude Code (primary). Lovable possible for early UI prototyping only. Likely Next.js or SvelteKit
- **Backend/API:** Node or Python (FastAPI)
- **Database:** PostgreSQL or SQLite to start
- **Vector DB:** ChromaDB or Qdrant (for RAG/LLM context)
- **LLM runtime:** Ollama (local, sovereign)
- **Transcription:** Whisper / faster-whisper (free, local, accurate)
- **Hosting:** Hetzner preferred (cheaper, sovereignty-aligned, GPU servers available) over AWS. DigitalOcean as fallback.

## Video Sources
- YouTube (RSS feed + Data API v3)
- Rumble (RSS feed)
- BitChute (RSS feed — confirmed working)
- All three use same unified ingest pipeline, per-platform embed templates

## Search (Free Tier)
- PostgreSQL full-text search to start (title, description, channel, platform, date)
- Upgrade path to MeiliSearch if needed later

## Approach
- Start with simple video embeds (save on data/time)
- Automated RSS cron job pulls new videos from approved channels
- Curation layer: auto-publish trusted channels OR manual approval queue
- Transcribe in background over time as cheaply as possible (Whisper)
- Build LLM knowledge base from transcripts + whale.to + books/blogs
- RAG pipeline connects LLM to indexed content

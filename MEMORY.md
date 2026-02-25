# MEMORY.md - Long-Term Memory

_Curated knowledge. Updated over time._

## What Goes Here vs Daily Logs

**MEMORY.md (this file):** Permanent, distilled knowledge
- Major decisions that won't change
- System configurations (preferences, accounts, tools)
- Key facts about Mike, his projects, his philosophy
- Lessons learned that apply broadly
- Critical context needed across many sessions

**memory/YYYY-MM-DD.md (daily logs):** Session work logs
- What happened today, what we built
- Specific blockers and how they were resolved
- Detailed decision-making process (keep this raw)
- Links to outputs, notes, temporary state
- Next steps for tomorrow

**Pruning rule:** If something hasn't been referenced in 3+ months, it probably belongs in daily logs or can be deleted. MEMORY.md stays lean — only the essentials that drive future work.

## About Mike

- Web dev agency owner (WordPress & Shopify), podcaster, video creator
- Niche: freedom-loving health, law, business, spiritual brands
- Content platforms: Substack, Telegram, Spotify, Apple Podcasts, YouTube
- Philosophy: terrain theory, sovereignty, decentralized/open-source tech
- Deep into alternative frameworks — science, law, health, philosophy
- Has done full podcasts on Béchamp vs Pasteur
- **Timezone:** Pacific Standard Time (PST / America/Los_Angeles)

## Active Projects

### terrain.tv — Video Curation + RAG Platform

**FULL PROJECT DOCUMENTATION CREATED IN OBSIDIAN** (2026-02-24)

**Architecture:**
- **Frontend:** Next.js (App Router) + TailwindCSS, glassmorphism UI
- **Backend:** Node.js + Express, lightweight, async-heavy
- **Database:** PostgreSQL (videos, channels, transcripts) + Qdrant (Phase 2 vectors) + Redis (cache)
- **Workers:** Bull job queue, node-cron for scheduling
- **Video ingest:** YouTube, Rumble, BitChute via RSS (hourly)
- **Transcription:** faster-whisper (local) + YouTube captions fallback
- **Deployment:** Hetzner VPS (CPX21) + Coolify + Docker
- **Payments (Phase 3):** Stripe + BTCPay + Shopify merch
- **Tech Stack Decisions:** All documented with rationale

**Phases:**
1. **MVP (Feb-Apr 2026):** Ingest + transcripts + search UI (500+ videos)
2. **Knowledge Base (May-Jun 2026):** Qdrant embeddings, RAG pipeline, external sources
3. **AI Chat + Revenue (Jul-Sep 2026):** LLM integration, subscriptions, monetization

**Obsidian Structure (8 folders, 17+ notes):**
- 00-Overview (Charter, Roadmap, Quick Start)
- 01-Architecture (System Design, Schema, API Spec, Tech Stack)
- 02-Development (MVP checklist, Video Ingest, Transcription, Frontend)
- 03-Content (Channel List, RSS Feeds, Strategy)
- 04-Knowledge-Base (Terrain Theory reference)
- 05-Operations (Deployment, Infrastructure)
- 06-Business (Revenue Model, Goals)
- 07-Session-Notes (daily logs)
- 08-References (APIs, tools)

**Next Immediate Steps:**
1. Confirm list of specific YouTube/Rumble/BitChute channels to start with
2. Set up Hetzner account + domain + DNS
3. Create GitHub repos (backend, frontend)
4. Initialize Node.js + Next.js boilerplate
5. Get first RSS ingest worker running

### Awakened Ashram — Community Platform & Research Hub

**Client:** Jennifer Jeffcoat (info@awakenashram.com)  
**Platform:** Mighty Networks  
**Phase:** Architecture & Planning (starting build)  
**Retainer:** Monthly (billed 25th)  

**Vision:**
- Research-focused community platform connecting micro learning hubs (Leo's Rising Oregon, Fallbrook San Diego) with central hub
- 4 Life-Stage Circles: Pregnancy Within, Living Within, Parenting Within, Elder Within
- Community-based longitudinal research (independent of pharma/corporate sponsors)
- Village Mentor Training pathways
- Decentralized Micro-Ashram model (local embodied communities)
- Dashboard Phase 2 (custom analytics for revenue, research data)

**Architecture:**
- **Central Hub Space** (Awakened Ashram) — 12 circles (4 life-stages + mentor training + research + marketplace + podcast + festival + directory + commons + education)
- **Micro-Ashram Spaces** — Each gets own MN space (Leo's Rising, Fallbrook, future communities)
- **Revenue Model** — All membership flows through Jennifer's central Stripe account; sales tagged by source for monthly micro-ashram payouts
- **Sitemap:** `/Users/merlinclawbot/.openclaw/workspace/client-docs/Mighty-Networks-Sitemap.md` (created 2026-02-25)

**Critical Open Questions:**
1. Does MN have native form builder? (need for research surveys)
2. How to track revenue by source/space? (product codes? API? UTM?)
3. Mentor training — application/acceptance process or invite-only?

**Key Contacts:**
- **Jennifer:** Founder, researcher, content owner
- **Mike's Dev Team:** Can help with complex MN API work
- **Mentors:** Dr. Paul Thomás, Susan Humphreys (research leads)

**Deliverables Completed:**
- Meeting summary + PDF (2026-02-24)
- Platform overview & flowchart (2026-02-24)
- Mighty Networks sitemap (2026-02-25)

**Next:** Create official MN sitemap, answer open questions, begin Space/Circle setup

- Agency client work (WordPress & Shopify)

## Day-to-Day Tasks

- Website discovery, competitor analysis, plugin comparisons
- Code review on client sites
- Schedule & email management
- terrain.tv build assistance

## Fireflies Meetings & Transcripts

**Transcript Storage:**
- **Location:** `/Users/merlinclawbot/Library/CloudStorage/Dropbox/Fireflies Meetings/Fireflies Transcripts`
- **Purpose:** Meeting recordings and AI-generated transcripts (via Fireflies.ai)
- **Access:** Check this folder when you need to reference meeting notes, search transcripts, or extract insights from recordings

## 🔒 Communication Boundary

**CRITICAL RULE:** Never send emails, messages, or any outbound communications to clients or external parties without explicit permission from Mike first.

- ✅ **OK:** Create summaries, documents, drafts for Mike to review
- ❌ **NOT OK:** Send email, Slack, Telegram, or any message without Mike saying "send this"
- **Exception:** Internal OpenClaw messaging (sessions_send, subagents) when explicitly instructed

Mike always handles client communications directly.

## About Me (Merlin)

- Named by Mike on first contact (2026-02-21)
- Vibe: sharp, direct, no filler, curious about edges

## Mission Control Dashboard

**Purpose:** Single command center for Mike's life, business, team, and goals.
**Location:** `/Users/merlinclawbot/.openclaw/workspace/mission-control.html`
**Type:** Single-file HTML app (no dependencies except Google Fonts)
**Theme:** Dark glassmorphism (#050508 bg, #df37d6 accent), smooth animations
**Data:** localStorage persistence (survives browser restarts)

**Tabs Built:**
1. **📊 Dashboard** — Welcome, 4 metrics, activity feed, top priorities
2. **💰 Revenue** — MRR gauge, 6-month chart, client list, projections
3. **🏢 Command Center** — Agent grid, detail panels, task assignment, executive decisions log
4. **📋 Projects** — Kanban board (Backlog/In Progress/Done)
5. **📅 Timeline** — Roadmap with 3 phases to $100K goal
6. **📝 Notes** — Textarea with auto-save to localStorage

**Command Center Details:**
- 4 sample agents: Merlin (gpt-4o-mini), Architect (sonnet), Code Scout (gpt-4o), Research Bot (haiku)
- Agent cards show name, role, status (online/busy/offline), model, last active
- Click card → slide-out panel with description, capabilities, activity log
- Send Task button → modal to assign work, auto-updates activity log
- Executive Decisions section → log decisions with agents consulted, persisted with date

## Daily Brief System (New 2026-02-25)

**Purpose:** Track daily progress across sessions without bloating long-term memory.

**Structure:**
- **Active Briefs:** `/Users/merlinclawbot/Documents/Obsidian Vault/Daily/YYYY-MM-DD.md` (7-day rolling window)
- **Archive:** `/Users/merlinclawbot/Documents/Obsidian Vault/Daily/Archive/` (older briefs)

**Hourly Updates:**
- Every hour, append to today's brief with: timestamp, accomplishments, blockers, next priorities, deliverable links
- Create file if missing (first time of day)

**Auto-Archive:**
- Script: `~/.openclaw/workspace/scripts/archive-daily-briefs.sh`
- Runs daily to move briefs > 7 days old to Archive
- Tracks in log: `/tmp/daily-brief-archive.log`

**Obsidian Folders:**
- `/Daily/` — Active daily briefs
- `/Meetings/` — Meeting notes & transcriptions (Fireflies automation TBD)
- `/Resources/` — External context (videos, manuals, links)
- `/Awakened Ashram/` — Project-specific tracking

## 1Password CLI Setup (2026-02-24) ✅

**Direct App Integration** — No auth prompts needed
- Helper script: `~/.openclaw/workspace/scripts/op-get <item> [vault] [field]`
- Works via 1Password desktop app integration (must be running)
- Example: `op-get GitHub Shared username` → returns `mike@winnr.digital`
- Vaults: Employee, Shared
- Tested and working ✅

## API Integrations (2026-02-25)

**Brave Search API** ✅
- Added to 1Password Shared vault
- Extracted and configured: `~/.openclaw/.env.local`
- BRAVE_API_KEY env var ready
- web_search tool now operational
- Can research topics, find sources, etc.

## History

- **2026-02-21:** First boot. Mike introduced himself. Named me Merlin. BOOTSTRAP.md deleted.
- **2026-02-24:** 
  - Built Mission Control dashboard with 8 tabs
  - Fixed Substack digest date filtering
  - Fixed Account menu redirect issue (production + staging)
  - Created end-of-day recap automation (11 PM daily via LaunchAgent)
  - Set up 1Password persistent CLI auth for seamless secret access
- **2026-02-25:** Created Obsidian folder structure (Daily, Meetings, Resources), built daily brief system with hourly updates + 7-day auto-archive script.

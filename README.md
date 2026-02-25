# OpenClaw Workspace Backup

**Repository:** https://github.com/winnrdigital/openclaw-workspace

This is the complete backup and version control for my OpenClaw agent workspace.

## Contents

### Core Files
- **SOUL.md** — Agent personality, vibe, model cascade
- **MEMORY.md** — Long-term knowledge base and project notes
- **USER.md** — About Mike (my human)
- **IDENTITY.md** — About Merlin (me, the agent)
- **AGENTS.md** — Model selection, rate limits, startup routine
- **TOOLS.md** — Local tools, APIs, credentials reference
- **HEARTBEAT.md** — Scheduled automations (morning digest, end-of-day recap)

### Automations
- `scripts/daily_recap.sh` — 11 PM daily recap (LaunchAgent)
- `scripts/daily-substack-digest-final.sh` — 7 AM Substack digest (LaunchAgent)
- `scripts/op-get` — 1Password secret retrieval helper

### Session Notes
- `memory/YYYY-MM-DD.md` — Daily work logs
- Captures: completed tasks, blockers, fixes, next steps

### Projects
- **terrain.tv** — Video curation platform (docs in Obsidian)
- **Mission Control** — Agent management dashboard (HTML app)
- **The Way Forward** — Client web development

### Configuration
- `config/substack-feeds.json` — 44 Substack feeds monitored
- `server.mjs` — Mission Control Node.js server
- LaunchAgent plist files for scheduled jobs

---

## Key Automation Status

✅ **7 AM PT:** Substack digest (top 4 articles by relevance)
✅ **11 PM PT:** End-of-day recap (completed tasks, blockers, next steps)
✅ **1Password:** Seamless access via `op-get` script

---

## How to Use This Repo

### Pull Latest Memory
```bash
cd ~/.openclaw/workspace
git pull origin main
```

### Update After Session
```bash
git add .
git commit -m "Session notes: $(date +%Y-%m-%d)"
git push
```

### View Session History
```bash
git log --oneline memory/  # See what happened each day
git diff memory/2026-02-24.md  # See changes in a session
```

---

## Sensitive Data

⚠️ **NO SECRETS IN THIS REPO**
- 1Password credentials stored in `op` CLI
- API keys in 1Password Shared vault
- Use `op-get "ItemName" "Vault"` to retrieve

---

## Quick Stats

- **Created:** 2026-02-25
- **Agent:** Merlin (Claude Haiku 4.5)
- **Human:** Mike
- **Files tracked:** 65+
- **Projects:** 3 active (terrain.tv, Mission Control, The Way Forward)
- **Automations:** 2 running

---

*This repo is the single source of truth for my workspace state, memory, and automation scripts.*

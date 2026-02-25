# TOOLS.md - Local Setup Reference

Your local environment and tools configuration.

## Email

### gogcli (Primary CLI)
- **Path:** `/opt/homebrew/bin/gog`
- **Wrapper:** `/Users/merlinclawbot/.openclaw/bin/gog-safe` (use this for safety)
- **Account:** merlinclawbot@gmail.com
- **Auth:** OAuth2 read-only (no send)
- **Common commands:**
  - `gog-safe gmail search 'is:unread'` — List unread
  - `gog-safe gmail get [ID]` — Read email
  - `gog-safe gmail drafts create` — Create draft
  - `gog-safe gmail url [threadId]` — Get Gmail web link

### 1Password CLI
- **Path:** `/opt/homebrew/bin/op`
- **Auth:** Desktop app integration (enabled)
- **Vaults:** Employee, Shared
- **Common commands:**
  - `eval $(op signin)` — Authenticate (required before using op)
  - `op item get 'Gmail - merlinclawbot' --vault Shared` — Get credentials
  - `op vault list` — List vaults

## Knowledge Management

### Obsidian
- **Vault:** `/Users/merlinclawbot/Documents/Obsidian Vault`
- **CLI:** obsidian-cli (default vault set)
- **Common commands:**
  - `obsidian-cli search-content "query"` — Search notes
  - `obsidian-cli create "Folder/Note" --content "..."` — Create note
  - `obsidian-cli move "old/path" "new/path"` — Move/rename (updates links)

### Workspace Memory
- **Long-term memory:** `/Users/merlinclawbot/.openclaw/workspace/MEMORY.md`
- **Daily notes:** `/Users/merlinclawbot/.openclaw/workspace/memory/YYYY-MM-DD.md`
- **Usage:** Search with `memory_search()`, read with `memory_get()`

## Development

### GitHub
- **CLI:** `gh` (GitHub CLI)
- **Auth:** Configure with `gh auth login`
- **Common:** `gh issue list`, `gh pr list`, `gh api`

### Node.js
- **Version:** v22.22.0
- **Manager:** npm

### Homebrew
- **Path:** `/opt/homebrew/`
- **Update:** `brew update && brew upgrade`

## System

### Terminal
- **Shell:** zsh
- **Config:** `~/.zshrc`
- **OpenClaw completions:** `~/.openclaw/completions/openclaw.zsh`

### Timezone
- **System:** PST / America/Los_Angeles

## API Keys & Secrets

**All stored in 1Password (Shared vault):**
- Gmail (OAuth via gogcli keychain)
- OpenAI (for fallback LLM)
- **Brave Search API** (web_search tool) ✅
- Other service credentials (as added)

**Never store in:**
- Config files
- Environment files
- Git repositories

### Retrieval Helper
Use the `op-get` script:
```bash
# Get any secret
bash ~/.openclaw/workspace/scripts/op-get "ItemName" "Shared" "field"

# Example: Get Brave API key
bash ~/.openclaw/workspace/scripts/op-get "Brave Search" "Shared" "credential"
```

### Configured APIs
- **Brave Search:** ✅ Ready (BRAVE_API_KEY env var set)
  - Location: `~/.openclaw/.env.local`
  - Used by: web_search tool
  - Status: Active

## Quick Reference

### Check what's running
```bash
openclaw status
```

### View session status & token usage
```bash
session_status
```

### Search your long-term memory
```bash
memory_search "query about prior work"
memory_get /path/MEMORY.md
```

### Create daily note
```bash
obsidian-cli create "Daily/2026-02-24" --content "# 2026-02-24"
```

### List unread emails
```bash
gog-safe gmail search 'is:unread' --max 10
```

## Workspace Paths

- **Home:** `/Users/merlinclawbot/.openclaw/workspace`
- **Scripts:** `/Users/merlinclawbot/.openclaw/workspace/scripts`
- **Memory:** `/Users/merlinclawbot/.openclaw/workspace/memory`
- **Obsidian:** `/Users/merlinclawbot/Documents/Obsidian Vault`
- **Bins:** `/Users/merlinclawbot/.openclaw/bin`

## Backup & Data

- **Keep local:** Workspace files, Obsidian vault, config
- **Sync:** None configured (can add iCloud, git, etc.)
- **Backup:** Manual or via automated backup script

---

**Last updated:** 2026-02-23

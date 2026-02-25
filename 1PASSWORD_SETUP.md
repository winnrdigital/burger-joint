# 1Password CLI - Direct Access Setup ✅

## What We Set Up

You now have **seamless 1Password access** via the desktop app integration. No need for authentication prompts — just use the helper script!

### How It Works

- **1Password App Integration:** Desktop app stays unlocked and handles all authentication
- **Helper Script:** `op-get` — simple wrapper that uses `op` CLI directly
- **Zero Configuration:** Works as long as your 1Password app is open/unlocked

### Your Vaults

```
Employee  (j6cl5ldtlgjbdgepqrnbt2fyx4)
Shared    (xyrzmcjidvbcuxm3oealcweena)
```

### Your Items (in Shared vault)
- GitHub
- Gemini Key
- OpenAI
- Telegram Bot Token
- The Way Forward Production
- The Way Forward Staging
- ElevenLabs
- Dropbox
- Filevault
- Kimi-K API
- OpenAI Image Gen

## Usage

### Get a Secret
```bash
# Get GitHub username
bash ~/.openclaw/workspace/scripts/op-get "GitHub" "Shared" "username"
# Returns: mike@winnr.digital

# Get password (default field)
bash ~/.openclaw/workspace/scripts/op-get "Gemini Key" "Shared"

# Get an API key
bash ~/.openclaw/workspace/scripts/op-get "OpenAI" "Shared" "api_key"
```

### In Scripts
```bash
#!/bin/bash

# Fetch and use secrets securely
GITHUB_USER=$(bash ~/.openclaw/workspace/scripts/op-get "GitHub" "Shared" "username")
OPENAI_KEY=$(bash ~/.openclaw/workspace/scripts/op-get "OpenAI" "Shared" "api_key")

# Use them
curl -H "Authorization: Bearer $OPENAI_KEY" https://api.openai.com/v1/models
```

### Find Available Fields
```bash
# List all items in a vault
op item list --vault Shared

# See all fields for an item
op item get "GitHub" --vault Shared
```

## Requirements

✅ **Must keep 1Password app running** (or at least unlocked)
- On macOS, it starts on login automatically
- Keep app in the background, no special configuration needed

## If You Need to Add Secrets

1. Open 1Password app
2. Create new item in "Shared" vault
3. Add fields (password, api_key, username, etc.)
4. Done — can access via `op-get` immediately

---

**Setup completed:** 2026-02-24 23:05 PST
**Status:** ✅ Working and tested

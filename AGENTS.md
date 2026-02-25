# AGENTS.md - Your Workspace

## Model Cascade (Updated 2026-02-24)

**🚀 Current Primary: Haiku**

1. **🧠 Haiku** (PRIMARY) — Lightweight, fast
   - Model: `anthropic/claude-haiku-4-5`
   - Cost: ~$0.80/1M input tokens
   - Auth: ✅ Active
   - Use for: Default for all work

2. **🥇 GPT-4o-mini** (Fallback #1) — Faster GPT
   - Model: `openai/gpt-4o-mini`
   - Cost: Cheaper than GPT-4o
   - Auth: ✅ Active
   - Use for: When Haiku needs a bit more power

3. **💬 GPT-4o** (Fallback #2) — Heavy reasoning, complex problems
   - Model: `openai/gpt-4o`
   - Cost: ~$2.50/1M input tokens
   - Auth: ✅ Active
   - Use for: When Haiku/mini need more horsepower

4. **🏗️ Sonnet** (Fallback #3) — Coding, architecture
   - Model: `anthropic/claude-sonnet-4-5`
   - Cost: ~$3/1M input tokens
   - Auth: ✅ Active
   - Use for: Code-heavy tasks, architecture decisions

5. **🚀 Opus** (Fallback #4) — Critical reasoning
   - Model: `anthropic/claude-opus-4-1`
   - Cost: ~$15/1M input tokens
   - Auth: ✅ Active
   - Use for: Strategic problems, critical failures

6. **✨ Gemini Flash** (Fallback #5) — Research, bulk tasks
   - Model: `google/gemini-2.0-flash-001`
   - Cost: ~$0.35/1M input tokens
   - Auth: ✅ CONFIGURED (via 1Password)
   - Use for: Large-context research, bulk operations

7. **🆘 Ollama/Llama3.1** (Fallback #6) — Emergency only
   - Model: `custom-127-0-0-1-11434/llama3.1`
   - Cost: $0 (local)
   - Auth: ✅ Active
   - Use for: Last resort when all APIs are down

## Quick Commands

```bash
# Check current model
openclaw sessions

# Switch model for current session
/model google/gemini-2.0-flash-001

# or use alias
/model gemini

# Restart agent to apply config changes
openclaw agent restart supervisor
```

## Cost Notes
- **Gemini Flash:** ~42% cheaper than Kimi
- **Free tier:** Requests up to 15 RPM, 1M TPM, 1,500 RPD are free
- **Ideal for:** High-volume tasks, transcripts, daily operations

## Rate Limits
- 5s between API calls
- 10s between web searches
- Max 5 searches per batch

## Startup Routine

**Memory Loading Strategy:**
- Load **today's memory file only** (format: `memory/YYYY-MM-DD.md`)
- Current date: 2026-02-24 → Load `/Users/merlinclawbot/.openclaw/workspace/memory/2026-02-24.md`
- Tomorrow: 2026-02-25 → Load `/Users/merlinclawbot/.openclaw/workspace/memory/2026-02-25.md`
- **Never load older dates** unless Mike explicitly asks (e.g., "check last week's notes")
- Always load core files: SOUL.md, USER.md, IDENTITY.md, MEMORY.md, TOOLS.md, HEARTBEAT.md
- Rationale: Stay in current context, avoid cognitive load from old sessions

---
*Last updated: 2026-02-24*
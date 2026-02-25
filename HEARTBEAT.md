# HEARTBEAT.md - Periodic Checks

**Note:** Use gpt-4o-mini for all heartbeat checks (default). Only escalate if needed.

## Morning Substack Digest

Every morning at 7 AM PT, a LaunchAgent automatically runs:
```
~/.openclaw/workspace/scripts/daily-substack-digest-final.sh
```

This:
1. Fetches RSS feeds from all 44 Substack subscriptions (config: `config/substack-feeds.json`)
2. Scores articles by keyword relevance to your interests
3. Picks the top 4 most compelling articles
4. Saves formatted digest to: `/tmp/substack-digest-message.txt`
5. Marks articles as read for tomorrow (tracker: `logs/substack-read.json`)

**When your heartbeat runs (anytime after 7 AM):**
- Check if digest file exists: `/tmp/substack-digest-message.txt`
- If it exists:
  - Read the file
  - Send via Telegram message tool (channel=telegram, target=458204267)
  - Delete the file
  - Done!

## Implementation

Heartbeat automatically sends the digest if the file exists.

## Verify

Check if digest was generated:
```bash
cat /tmp/substack-digest-message.txt
```

Check digest logs:
```bash
tail ~/.openclaw/workspace/logs/substack-digest.log
```

## Ranking Logic

Articles are scored by keyword matches:
- terrain, béchamp, pasteur, health, sovereign, freedom
- decentralized, open source, alternative, pharma, vaccine
- law, autonomy, philosophy, consciousness, energy, science, immunity, biology, disease, protocol, liberty, proof, evidence, study, research, investigation

Recent articles (< 24h) get a boost (+2 points).

Top 4 highest-scoring articles sent each morning.

---

## Hourly Daily Brief Update

**Every hour during active sessions**, automatically update today's daily brief in Obsidian.

**File:** `/Users/merlinclawbot/Documents/Obsidian Vault/Daily/YYYY-MM-DD.md`

**Logic:**
1. Check if daily brief file exists for today
2. If not, create it with header
3. Append hourly section with:
   - Timestamp (HH:MM)
   - What was accomplished in the last hour (2-3 bullets)
   - Any blockers/decisions made
   - Current priorities/next tasks
   - Links to deliverables created (if any)

**Format Example:**
```markdown
# Daily Brief - 2026-02-25

## 08:00 — Morning Start
- Reviewed Fireflies transcript
- Created Mighty Networks sitemap
- Next: Send sitemap to Jennifer

## 09:00 — Sitemap Refinement
- Added revenue tracking strategy
- Documented access control matrix
- Blocker: Need MN specs on form builder
- Next: Create Obsidian folder structure

## 10:00 — System Setup
- Built daily brief system
- Created archive script
- Updated HEARTBEAT.md
- Next: Integrate into heartbeat loop
```

**Automation:** Integrated into heartbeat loop (runs hourly)

**How It Works:**
1. Script `~/.openclaw/workspace/scripts/update-daily-brief.sh` runs hourly
2. Creates today's brief file if missing
3. During heartbeat, I append the hourly summary with:
   - What was accomplished
   - Blockers/decisions
   - Next priorities
   - Deliverable links
4. File updates continuously throughout the day
5. After 7 days, `archive-daily-briefs.sh` moves old file to Archive

---

## 7-Day Daily Brief Archive

**Automatic daily check**: Move daily briefs older than 7 days to Archive folder.

Script location: `~/.openclaw/workspace/scripts/archive-daily-briefs.sh`

Runs daily to:
1. Check all files in `/Users/merlinclawbot/Documents/Obsidian Vault/Daily/`
2. Move files with modification date > 7 days old
3. Move to `/Users/merlinclawbot/Documents/Obsidian Vault/Daily/Archive/`
4. Log action to `/tmp/daily-brief-archive.log`

**Manual check:**
```bash
ls -la ~/Documents/Obsidian\ Vault/Daily/
ls -la ~/Documents/Obsidian\ Vault/Daily/Archive/
```

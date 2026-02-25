# Substack Daily Digest - Cron Setup

## How It Works

1. **blogwatcher** monitors 44 Substack feeds (stored locally in `~/.config/blogwatcher/`)
2. **Daily at 7 AM PT**, OpenClaw spawns a subagent that:
   - Runs the digest script to fetch top 4 articles
   - Generates summaries for each
   - Sends formatted message to Telegram
   - Marks articles as read for tomorrow

## Installation

The digest is set up via **OpenClaw Cron**. To verify it's working:

```bash
# Check if LaunchAgent is loaded
launchctl list | grep substack

# View digest logs
tail -f ~/.openclaw/workspace/logs/substack-digest.log
```

## Files

- **Digest script**: `~/.openclaw/workspace/scripts/daily-substack-digest.sh`
- **Feed database**: `~/.config/blogwatcher/` (auto-managed)
- **Logs**: `~/.openclaw/workspace/logs/substack-digest.log`
- **LaunchAgent**: `~/Library/LaunchAgents/com.openclaw.substack-digest.plist`

## Manual Test

Run manually to test:
```bash
~/.openclaw/workspace/scripts/daily-substack-digest.sh
```

View output:
```bash
cat ~/.openclaw/workspace/logs/substack-digest.log
```

## Feeds Tracked (44 total)

All your preferred reads on terrain theory, sovereignty, philosophy, health:
- Charles Eisenstein, Christine Massey, Dr. Sam Bailey, Corbett Report
- And 40 more curated authors across your list

## To Disable

```bash
launchctl unload ~/Library/LaunchAgents/com.openclaw.substack-digest.plist
```

## To Re-Enable

```bash
launchctl load ~/Library/LaunchAgents/com.openclaw.substack-digest.plist
```

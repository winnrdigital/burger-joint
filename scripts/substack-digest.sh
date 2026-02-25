#!/bin/bash

# Substack Daily Digest - Run at 7 AM PT
# Scans all tracked Substack feeds and sends top 4 new articles via Telegram

set -e

LOG_FILE="/tmp/substack-digest-$(date +%Y%m%d).log"

{
  echo "=== Substack Digest Run: $(date) ==="
  
  # Scan for new articles
  echo "Scanning feeds..."
  blogwatcher scan > /tmp/blogwatcher-scan.txt 2>&1
  
  # Get articles and format for Telegram
  articles=$(blogwatcher articles --limit 4 --json 2>/dev/null || blogwatcher articles --limit 4 2>/dev/null)
  
  if [ -z "$articles" ]; then
    echo "No new articles found."
    exit 0
  fi
  
  # Format message
  message="📰 *Top 4 Substack Posts from Your Feeds*\n\n"
  
  # If blogwatcher supports JSON, parse it; otherwise do a simple format
  echo "$articles" | while IFS= read -r line; do
    if [[ ! -z "$line" ]]; then
      message="${message}• $line\n"
    fi
  done
  
  echo "Articles found, sending digest..."
  
} >> "$LOG_FILE" 2>&1

# Send via OpenClaw message tool (this will be called from a cron-spawned subagent)
echo "Digest ready at: $(date)"

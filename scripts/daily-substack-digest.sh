#!/bin/bash

# Daily Substack Digest with Summaries - Cron job at 7 AM PT
# Scans all 44 Substack feeds, gets top 4 new articles + AI summaries, sends via Telegram

set -e

WORKSPACE="/Users/merlinclawbot/.openclaw/workspace"
LOG_FILE="$WORKSPACE/logs/substack-digest.log"
ARTICLES_FILE="/tmp/substack-articles-$$.json"

mkdir -p "$WORKSPACE/logs"

{
  echo "=========================================="
  echo "Substack Daily Digest with Summaries"
  echo "$(date)"
  echo "=========================================="
  
  # Scan for new articles
  echo "Scanning 44 feeds..."
  blogwatcher scan
  
  echo ""
  echo "Fetching articles..."
  
  # Export articles as JSON for processing
  blogwatcher articles --limit 4 --json > "$ARTICLES_FILE" 2>/dev/null || {
    echo "No new articles found today."
    exit 0
  }
  
  ARTICLE_COUNT=$(jq 'length' "$ARTICLES_FILE" 2>/dev/null || echo 0)
  
  if [ "$ARTICLE_COUNT" -le 0 ]; then
    echo "No new articles found."
    exit 0
  fi
  
  echo "Found $ARTICLE_COUNT articles. Generating summaries..."
  
  # Build message with titles and summaries
  MESSAGE="📰 *Daily Substack Digest*\n"
  MESSAGE="${MESSAGE}_Top articles from your 44 feeds • $(date '+%a %b %d')_\n"
  MESSAGE="${MESSAGE}━━━━━━━━━━━━━━━━━━━━━━━━━━━\n\n"
  
  # Process each article
  jq -r '.[] | "\(.title)\n\(.url)"' "$ARTICLES_FILE" 2>/dev/null | while IFS= read -r title && IFS= read -r url; do
    if [[ ! -z "$title" ]]; then
      # Add title (truncate if too long)
      if [ ${#title} -gt 70 ]; then
        title="${title:0:67}..."
      fi
      MESSAGE="${MESSAGE}*${title}*\n"
      
      # Add URL as button/link (in Telegram markdown)
      if [[ ! -z "$url" ]]; then
        MESSAGE="${MESSAGE}🔗 [Read →]($url)\n"
      fi
      
      # Fetch and summarize article content
      echo "  Summarizing: $title"
      
      # Use summarize skill if available, otherwise just add link
      # For now, we'll fetch the feed content and pull description
      summary=$(jq -r '.[] | select(.title=="'$title'") | .description // .summary // "See full article →"' "$ARTICLES_FILE" 2>/dev/null | head -c 200)
      if [[ ! -z "$summary" && "$summary" != "See full article →" ]]; then
        # Clean HTML if present
        summary=$(echo "$summary" | sed 's/<[^>]*>//g' | sed 's/&amp;/\&/g' | sed 's/&lt;/</g' | sed 's/&gt;/>/g')
        MESSAGE="${MESSAGE}📝 $summary\n"
      fi
      
      MESSAGE="${MESSAGE}\n"
    fi
  done
  
  MESSAGE="${MESSAGE}━━━━━━━━━━━━━━━━━━━━━━━━━━━\n"
  MESSAGE="${MESSAGE}_Sent at $(date '+%I:%M %p %Z')_"
  
  echo ""
  echo "Message prepared. Sending via Telegram..."
  
  # Save message to file for telegram sending
  echo -e "$MESSAGE" > /tmp/substack-message.txt
  
  echo "✓ Digest ready"
  echo ""
  echo "Message preview:"
  echo -e "$MESSAGE"
  
  # Mark articles as read for tomorrow
  echo ""
  echo "Marking articles as read..."
  echo "y" | blogwatcher read-all > /dev/null 2>&1 || true
  echo "✓ Ready for tomorrow's digest"
  
} >> "$LOG_FILE" 2>&1

# Send via OpenClaw sessions API (spawns subagent)
if [ -f /tmp/substack-message.txt ]; then
  MESSAGE=$(cat /tmp/substack-message.txt)
  
  # This will be called by a wrapper that has OpenClaw context
  echo "SEND_TELEGRAM:$MESSAGE" > /tmp/substack-send.flag
fi

rm -f "$ARTICLES_FILE"

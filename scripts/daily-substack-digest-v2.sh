#!/bin/bash

# Daily Substack Digest v2 - Save to file for heartbeat to send
# Runs at 7 AM PT via LaunchAgent
# Generates digest, saves to temp file for heartbeat pickup

WORKSPACE="/Users/merlinclawbot/.openclaw/workspace"
LOG_FILE="$WORKSPACE/logs/substack-digest.log"
DIGEST_FILE="$WORKSPACE/logs/substack-digest-ready.txt"

mkdir -p "$WORKSPACE/logs"

{
  echo "=========================================="
  echo "Substack Daily Digest - $(date)"
  echo "=========================================="
  
  # Scan for new articles
  echo "Scanning 44 feeds..."
  blogwatcher scan
  
  echo ""
  echo "Fetching top 4 articles..."
  
  # Get articles
  ARTICLE_LIST=$(blogwatcher articles --limit 4 2>/dev/null)
  ARTICLE_COUNT=$(echo "$ARTICLE_LIST" | grep -c . || echo 0)
  
  if [ "$ARTICLE_COUNT" -le 0 ]; then
    echo "No new articles found today."
    DIGEST="📰 *Substack Digest - No Updates*\n\n$(date '+%a %b %d, %I:%M %p %Z')\n\nNo new articles in your 44 feeds today."
  else
    echo "Found $ARTICLE_COUNT articles."
    
    # Format with titles only (summaries from descriptions)
    DIGEST="📰 *Daily Substack Digest*\n_$(date '+%a %b %d') • Top articles from your 44 feeds_\n\n━━━━━━━━━━━━━━━━━━━━━━━\n\n"
    
    while IFS= read -r article; do
      if [ ! -z "$article" ]; then
        DIGEST="${DIGEST}• ${article}\n"
      fi
    done <<< "$ARTICLE_LIST"
    
    DIGEST="${DIGEST}\n━━━━━━━━━━━━━━━━━━━━━━━\n_$(date '+%I:%M %p %Z')_"
  fi
  
  # Save digest to file for heartbeat to pick up
  echo -e "$DIGEST" > "$DIGEST_FILE"
  
  echo "✓ Digest saved to: $DIGEST_FILE"
  
  # Mark articles as read for tomorrow
  echo "Marking articles as read..."
  echo "y" | blogwatcher read-all > /dev/null 2>&1 || true
  echo "✓ Ready for tomorrow's digest"
  
} >> "$LOG_FILE" 2>&1

echo "" >> "$LOG_FILE"
echo "Digest file ready at: $DIGEST_FILE" >> "$LOG_FILE"

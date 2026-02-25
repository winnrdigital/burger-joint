#!/bin/bash

# End of Day Recap - 11 PM
# Generates a breakdown of today's work and sends via Telegram
# Usage: ./end-of-day-recap.sh

OBSIDIAN_DAILY="/Users/merlinclawbot/Documents/Obsidian Vault/Daily"
TODAY=$(date +%Y-%m-%d)
BRIEF_FILE="$OBSIDIAN_DAILY/$TODAY.md"
RECAP_FILE="/tmp/eod-recap-$TODAY.txt"

# Function to extract section from daily brief
extract_section() {
    local section_name="$1"
    grep -A 100 "^## " "$BRIEF_FILE" | grep -A 10 "$section_name" | tail -9
}

# Generate recap
{
    echo "📋 END OF DAY RECAP - $(date +%Y-%m-%d)"
    echo ""
    
    # Read completed tasks
    echo "🎯 COMPLETED TASKS"
    echo "================================"
    grep "^## " "$BRIEF_FILE" | sed 's/^## //'
    echo ""
    
    # Current work
    echo "🔄 WORK IN PROGRESS"
    echo "================================"
    echo "[To be filled from daily context]"
    echo ""
    
    # Major blockers
    echo "🚧 BLOCKERS"
    echo "================================"
    echo "[Extract blockers from brief]"
    echo ""
    
    # Lessons & failures
    echo "💡 LESSONS & FAILURES"
    echo "================================"
    echo "[Extract from daily reflections]"
    echo ""
    
    # Next day's plan
    echo "📅 TOMORROW'S PRIORITIES"
    echo "================================"
    echo "[From next steps in brief]"
    echo ""
    
    echo "---"
    echo "Generated: $(date +%H:%M:%S)"
    
} > "$RECAP_FILE"

# Send via Telegram (to be integrated)
# curl -X POST -d "chat_id={chat_id}&text=$(cat $RECAP_FILE)" <telegram_api_url>

echo "✅ End of day recap generated: $RECAP_FILE"
cat "$RECAP_FILE"

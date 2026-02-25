#!/bin/bash

# Generate End of Day Recap - 11 PM
# Reads today's daily brief and generates a recap
# Saves to /tmp/eod-recap.txt for heartbeat to send
# Usage: ./generate-eod-recap.sh

OBSIDIAN_DAILY="/Users/merlinclawbot/Documents/Obsidian Vault/Daily"
TODAY=$(date +%Y-%m-%d)
BRIEF_FILE="$OBSIDIAN_DAILY/$TODAY.md"
OUTPUT_FILE="/tmp/eod-recap.txt"
LOG_FILE="$HOME/.openclaw/workspace/logs/eod-recap.log"

# Create log dir if needed
mkdir -p "$(dirname "$LOG_FILE")"

# Log function
log() {
    echo "[$(date +'%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

log "Starting end-of-day recap generation for $TODAY"

# Check if daily brief exists
if [ ! -f "$BRIEF_FILE" ]; then
    log "ERROR: No daily brief found for $TODAY"
    exit 1
fi

# Generate the recap
{
    echo "📋 END OF DAY RECAP - $TODAY"
    echo ""
    echo "🎯 COMPLETED BY PROJECT"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    
    # Extract project-specific accomplishments from the brief
    # This will be filled during actual generation with context
    grep -E "^- |^  - " "$BRIEF_FILE" | grep -v "Next:" | head -15
    
    echo ""
    echo "🔄 WORK IN PROGRESS"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    grep "Next:" "$BRIEF_FILE" | tail -5
    
    echo ""
    echo "🚧 BLOCKERS"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    grep -i "blocker" "$BRIEF_FILE" || echo "None identified"
    
    echo ""
    echo "💡 LESSONS & FAILURES"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "(Filled during generation with session context)"
    
    echo ""
    echo "📅 TOMORROW'S PRIORITIES"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    grep "Next Session Priorities" -A 5 "$BRIEF_FILE" | tail -4 || echo "TBD"
    
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "Generated: $(date +'%l:%M %p')"
    
} > "$OUTPUT_FILE"

log "Recap generated successfully: $OUTPUT_FILE"
echo "✅ EOD recap saved to $OUTPUT_FILE"

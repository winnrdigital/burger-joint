#!/bin/bash

# Update Daily Brief - Hourly
# Called by heartbeat to append to today's daily brief in Obsidian
# Usage: ./update-daily-brief.sh

OBSIDIAN_DAILY="/Users/merlinclawbot/Documents/Obsidian Vault/Daily"
TODAY=$(date +%Y-%m-%d)
BRIEF_FILE="$OBSIDIAN_DAILY/$TODAY.md"
CURRENT_HOUR=$(date +%H:%M)

# Create Obsidian Daily folder if it doesn't exist
mkdir -p "$OBSIDIAN_DAILY"

# If file doesn't exist, create it with header
if [ ! -f "$BRIEF_FILE" ]; then
    cat > "$BRIEF_FILE" << EOF
# Daily Brief - $TODAY

## $CURRENT_HOUR — Session Start
- [Session started]
- Awaiting first update...

EOF
fi

# Append the hourly update prompt
# This will be filled in by context during actual heartbeat execution
# For now, we're just creating the structure

echo "✅ Daily brief for $TODAY is ready at: $BRIEF_FILE"

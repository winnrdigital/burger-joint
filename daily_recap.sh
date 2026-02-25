#!/bin/bash

# Path to today's memory log
MEMORY_PATH="/Users/merlinclawbot/.openclaw/workspace/memory/$(date +%Y-%m-%d).md"

# Check if memory file exists
if [ ! -f "$MEMORY_PATH" ]; then
  exit 0
fi

# Extract information from the daily memory
COMPLETED=$(sed -n '/## Completed/,/## Fixed/p' $MEMORY_PATH | sed '$ d' | tail -n +2)
FIXED=$(sed -n '/## Fixed/,/## Next Session/p' $MEMORY_PATH | sed '$ d' | tail -n +2)
NEXT_SESSION=$(sed -n '/## Next Session/,/## Key Context/p' $MEMORY_PATH | sed '$ d' | tail -n +2)

# Create the report with emoji formatting
REPORT="📋 *END-OF-DAY RECAP*

✅ *Completed Tasks:*
$COMPLETED

🔧 *Fixed/Issues:*
$FIXED

🎯 *Next Session Priority:*
$NEXT_SESSION

---
Generated: $(date '+%Y-%m-%d %H:%M:%S')"

# Save report to file for OpenClaw to send
echo "$REPORT" > /tmp/daily-recap-message.txt
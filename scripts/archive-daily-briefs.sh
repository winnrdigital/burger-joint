#!/bin/bash

# Archive Daily Briefs Older Than 7 Days
# Runs daily to move old daily brief files to Archive folder
# Usage: ./archive-daily-briefs.sh

DAILY_DIR="/Users/merlinclawbot/Documents/Obsidian Vault/Daily"
ARCHIVE_DIR="$DAILY_DIR/Archive"
LOG_FILE="/tmp/daily-brief-archive.log"
DAYS_THRESHOLD=7

# Create archive dir if it doesn't exist
mkdir -p "$ARCHIVE_DIR"

# Function to log
log_msg() {
    echo "[$(date +'%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

log_msg "=========================================="
log_msg "Starting daily brief archive check"

# Check if Daily directory exists
if [ ! -d "$DAILY_DIR" ]; then
    log_msg "ERROR: Daily directory not found at $DAILY_DIR"
    exit 1
fi

# Counter for archived files
ARCHIVED_COUNT=0

# Find all .md files in Daily folder (not in Archive subfolder)
while IFS= read -r -d '' file; do
    # Get filename only (for logging)
    filename=$(basename "$file")
    
    # Get file modification time
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        mod_time=$(stat -f "%m" "$file" 2>/dev/null)
    else
        # Linux
        mod_time=$(stat -c "%Y" "$file" 2>/dev/null)
    fi
    
    # Get current time
    current_time=$(date +%s)
    
    # Calculate age in seconds
    age_seconds=$((current_time - mod_time))
    age_days=$((age_seconds / 86400))
    
    # If file is older than threshold, move it
    if [ "$age_days" -gt "$DAYS_THRESHOLD" ]; then
        mv "$file" "$ARCHIVE_DIR/$filename"
        log_msg "Archived: $filename (age: ${age_days} days)"
        ((ARCHIVED_COUNT++))
    fi
done < <(find "$DAILY_DIR" -maxdepth 1 -name "*.md" -type f -print0)

if [ "$ARCHIVED_COUNT" -eq 0 ]; then
    log_msg "No files to archive (all briefs are < 7 days old)"
else
    log_msg "Archived $ARCHIVED_COUNT file(s)"
fi

log_msg "Archive check complete"
log_msg ""

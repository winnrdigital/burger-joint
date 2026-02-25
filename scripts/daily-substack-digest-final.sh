#!/bin/bash

# Daily Substack Digest with AI Ranking - Final Version
# Runs at 7 AM PT via LaunchAgent
# Uses Python script to fetch, rank, and format articles
# Sends to Telegram via message tool

WORKSPACE="/Users/merlinclawbot/.openclaw/workspace"
LOG_FILE="$WORKSPACE/logs/substack-digest.log"
DIGEST_FILE="$WORKSPACE/logs/substack-digest-ready.txt"
MSG_FILE="/tmp/substack-digest-message.txt"

mkdir -p "$WORKSPACE/logs"

{
  echo "=========================================="
  echo "Substack Daily Digest - AI Ranked"
  echo "$(date)"
  echo "=========================================="
  
  # Run the Python ranker script
  python3 "$WORKSPACE/scripts/rank-and-digest.py"
  
  # Check if message was generated
  if [ -f "$MSG_FILE" ]; then
    echo ""
    echo "Message generated. Saving for pickup..."
    cp "$MSG_FILE" "$DIGEST_FILE"
    echo "✓ Digest ready at: $DIGEST_FILE"
  else
    echo "Error: Message file not created"
    exit 1
  fi
  
} >> "$LOG_FILE" 2>&1

# Return exit code
exit $?

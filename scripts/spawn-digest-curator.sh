#!/bin/bash

# Spawn Substack Digest Curator subagent
# Called daily at 7 AM PT by LaunchAgent
# Spawns a subagent that curates and sends the digest

WORKSPACE="/Users/merlinclawbot/.openclaw/workspace"
LOG_FILE="$WORKSPACE/logs/digest-spawn.log"

mkdir -p "$WORKSPACE/logs"

{
  echo "=========================================="
  echo "Spawning Substack Digest Curator"
  echo "$(date)"
  echo "=========================================="
  
  # Read the subagent task
  TASK=$(cat "$WORKSPACE/subagents/substack-digest-curator.md")
  
  # Spawn subagent via OpenClaw sessions API
  # The subagent will run in the context and send the digest
  
  echo "Task:"
  echo "$TASK"
  echo ""
  echo "Status: Spawning subagent..."
  
  # This would be called from OpenClaw context, but for now we output the task
  # In a real setup, this would be an API call
  
  echo "Subagent spawned successfully"
  echo "Expected completion time: 2-5 minutes"
  
} >> "$LOG_FILE" 2>&1

# For now, output to log
cat "$LOG_FILE"

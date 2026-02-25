#!/bin/bash

# op-secret: Safely access 1Password secrets using persistent auth session
# Usage: op-secret <vault-name> <item-name> [field-name]
# Example: op-secret Shared "GitHub Token" password

set -e

VAULT="${1:?Missing vault name}"
ITEM="${2:?Missing item name}"
FIELD="${3:-password}"

# Socket setup
SOCKET_DIR="${OPENCLAW_TMUX_SOCKET_DIR:-${TMPDIR:-/tmp}/openclaw-tmux-sockets}"
SOCKET="$SOCKET_DIR/openclaw-op.sock"
SESSION="openclaw-op-persistent"

# Verify session exists
if ! tmux -S "$SOCKET" list-sessions -F "#{session_name}" 2>/dev/null | grep -q "^$SESSION$"; then
  echo "❌ Auth session not initialized. Run 1password-auth-init.sh first." >&2
  exit 1
fi

# Fetch the secret using the persistent session
# Use op with --account to be explicit
output=$(tmux -S "$SOCKET" send-keys -t "$SESSION":0.0 -- "op item get '$ITEM' --vault '$VAULT' --fields '$FIELD' --reveal" Enter 2>&1)
sleep 0.5

# Get the output from the pane
result=$(tmux -S "$SOCKET" capture-pane -p -J -t "$SESSION":0.0 -S -2 | tail -1)

# Check for errors
if echo "$result" | grep -q "not found\|error\|failed"; then
  echo "❌ Error: $result" >&2
  exit 1
fi

# Return the secret (safest to avoid logging)
echo "$result"

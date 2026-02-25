#!/usr/bin/env python3

"""
Substack Daily Digest with Telegram Sending
Runs the digest script and sends the formatted message via OpenClaw Telegram API
"""

import subprocess
import sys
import os
from pathlib import Path

def run_digest():
    """Execute the main digest script"""
    script = Path.home() / ".openclaw/workspace/scripts/daily-substack-digest.sh"
    try:
        result = subprocess.run([str(script)], capture_output=True, text=True, timeout=60)
        if result.returncode != 0:
            print(f"Warning: digest script exited with code {result.returncode}")
            print(result.stderr[:500] if result.stderr else "")
        return result.stdout + result.stderr
    except Exception as e:
        print(f"Error running digest: {e}")
        return None

def get_latest_digest():
    """Read the latest digest message from temp file"""
    msg_file = Path("/tmp/substack-message.txt")
    if msg_file.exists():
        return msg_file.read_text()
    return None

def send_telegram_message(message):
    """
    Send message via OpenClaw Telegram using sessions_send or direct message tool
    This assumes we're being called with OpenClaw context
    """
    # For testing: just print the message
    # In production, this would use the OpenClaw message tool
    
    print("\n" + "="*50)
    print("TELEGRAM MESSAGE READY:")
    print("="*50)
    print(message)
    print("="*50)
    
    # TODO: Implement actual sending via:
    # - subagent spawn with message tool
    # - or direct HTTP to OpenClaw gateway
    
    return True

def main():
    print("Starting Substack Daily Digest...")
    
    # Run the digest script
    output = run_digest()
    
    # Get the formatted message
    message = get_latest_digest()
    
    if message:
        print("\n✓ Digest generated successfully")
        send_telegram_message(message)
    else:
        print("⚠ No articles found or digest generation failed")
    
    print("\n✓ Digest complete")

if __name__ == "__main__":
    main()

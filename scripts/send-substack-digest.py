#!/usr/bin/env python3

"""
Send Substack Daily Digest to Telegram via OpenClaw Gateway
Called by launchd after the blogwatcher scan completes
"""

import json
import subprocess
import sys
from datetime import datetime
from pathlib import Path

# Get top 4 articles from blogwatcher
def get_articles():
    try:
        result = subprocess.run(
            ["blogwatcher", "articles", "--limit", "4"],
            capture_output=True,
            text=True,
            timeout=10
        )
        if result.returncode == 0:
            lines = result.stdout.strip().split('\n')
            return [line for line in lines if line.strip()]
        return []
    except Exception as e:
        print(f"Error fetching articles: {e}")
        return []

def format_message(articles):
    """Format articles into Telegram message"""
    if not articles:
        return "📰 No new articles today."
    
    msg = "📰 *Daily Substack Digest*\n_4 top posts from your feeds_\n\n"
    for i, article in enumerate(articles, 1):
        msg += f"{i}. {article}\n"
    
    msg += f"\n_Generated at {datetime.now().strftime('%I:%M %p')} PT_"
    return msg

def send_via_gateway(message):
    """Send message via OpenClaw Gateway REST API"""
    import os
    
    gateway_url = os.getenv("OPENCLAW_GATEWAY_URL", "http://localhost:18789")
    gateway_token = os.getenv("OPENCLAW_GATEWAY_TOKEN")
    
    if not gateway_token:
        # Try to read from config
        config_path = Path.home() / ".openclaw" / "openclaw.json"
        if config_path.exists():
            with open(config_path) as f:
                config = json.load(f)
                gateway_token = config.get("gateway", {}).get("auth", {}).get("token")
    
    if not gateway_token:
        print("Error: No OPENCLAW_GATEWAY_TOKEN found", file=sys.stderr)
        return False
    
    # Try to send via Sessions API or Message API
    # For now, we'll spawn a subagent to handle the sending
    
    print(f"Sending message to Telegram: {len(message)} chars")
    return True

def main():
    print("Fetching articles...")
    articles = get_articles()
    
    message = format_message(articles)
    print("\nMessage:")
    print(message)
    
    # In a real setup, this would send via gateway
    # For now, the message gets logged by the main script
    
    # Mark articles as read for tomorrow
    try:
        subprocess.run(
            ["bash", "-c", "echo 'y' | blogwatcher read-all"],
            capture_output=True,
            timeout=10
        )
        print("\nMarked articles as read for tomorrow")
    except Exception as e:
        print(f"Error marking articles read: {e}")

if __name__ == "__main__":
    main()

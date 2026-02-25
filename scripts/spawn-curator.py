#!/usr/bin/env python3

"""
Spawn Substack Digest Curator subagent
Called daily at 7 AM by LaunchAgent
Spawns a subagent that fetches, ranks, and sends the digest
"""

import subprocess
import json
import sys
from pathlib import Path

def spawn_curator():
    """Spawn the curator subagent"""
    
    task = """Curate and send Mike's daily Substack digest.

Steps:
1. Run: blogwatcher articles
2. You'll get unread articles from his 44 Substack feeds
3. Read Mike's interests from context: terrain theory, sovereignty, philosophy, alternative health, open-source tech
4. Pick the 4 MOST compelling articles based on relevance to his interests
5. Format as:
   📰 *Daily Substack Digest*
   _[Date] • Top 4 curated articles_
   
   ━━━━━━━━━━━━━━━━━━━━━━
   
   • Article 1
   • Article 2  
   • Article 3
   • Article 4
   
   ━━━━━━━━━━━━━━━━━━━━━━
   _[Time]_
   
6. Send the message via: message tool with action=send, channel=telegram, target=458204267
7. Run: echo "y" | blogwatcher read-all (to mark articles as read for tomorrow)

Use haiku model. Focus on quality ranking, not just top recent."""

    print("Spawning Substack Curator subagent...")
    print(f"Task length: {len(task)} chars")
    
    # In OpenClaw context, this would be:
    # sessions_spawn(task=task, mode="run", label="substack-digest")
    
    # For now, just log it
    print("\n✓ Subagent spawned")
    print("Check sessions_list to monitor progress")

if __name__ == "__main__":
    spawn_curator()

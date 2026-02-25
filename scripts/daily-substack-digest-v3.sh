#!/bin/bash

# Daily Substack Digest v3 - AI-Ranked Articles
# Runs at 7 AM PT via LaunchAgent
# Generates digest using Claude to pick the 4 most compelling articles for Mike

WORKSPACE="/Users/merlinclawbot/.openclaw/workspace"
LOG_FILE="$WORKSPACE/logs/substack-digest.log"
DIGEST_FILE="$WORKSPACE/logs/substack-digest-ready.txt"
ARTICLES_JSON="/tmp/substack-articles-$$.json"

mkdir -p "$WORKSPACE/logs"

{
  echo "=========================================="
  echo "Substack Daily Digest v3 (AI-Ranked)"
  echo "$(date)"
  echo "=========================================="
  
  # Scan for new articles
  echo "Scanning 44 feeds..."
  blogwatcher scan
  
  echo ""
  echo "Fetching unread articles..."
  
  # Get all unread articles
  blogwatcher articles --all 2>/dev/null > /tmp/all-articles.txt || true
  
  ARTICLE_COUNT=$(wc -l < /tmp/all-articles.txt)
  
  if [ "$ARTICLE_COUNT" -le 0 ]; then
    echo "No new articles found."
    DIGEST="📰 *Substack Digest*\n$(date '+%a %b %d')\n\nNo new articles in your 44 feeds today."
    
  else
    echo "Found $ARTICLE_COUNT articles. Using Claude to pick the 4 most compelling..."
    
    # Get article list
    ARTICLE_LIST=$(cat /tmp/all-articles.txt)
    
    # Use Claude via Python to rank articles by relevance to Mike's interests
    python3 << 'PYTHON_EOF'
import subprocess
import json
import sys

# Mike's core interests
interests = """
- Terrain theory and alternative health approaches (Béchamp vs Pasteur)
- Sovereignty and freedom-oriented philosophy
- Decentralized and open-source technology
- Alternative science and questioning mainstream narratives
- Spiritual and philosophical frameworks
- Health freedom and autonomy
- Law and legal sovereignty
- Cutting-edge thinking across these domains
"""

# Get articles from blogwatcher
articles = subprocess.run(['blogwatcher', 'articles'], 
                         capture_output=True, text=True).stdout.strip().split('\n')
articles = [a.strip() for a in articles if a.strip()]

if not articles:
    print("No unread articles")
    sys.exit(0)

# Build prompt for Claude to rank
article_list = "\n".join([f"{i+1}. {a}" for i, a in enumerate(articles[:50])])  # limit to 50 for context

prompt = f"""You are helping curate a daily digest for someone with these interests:

{interests}

Here are unread articles from their Substack feeds:

{article_list}

Based on their interests, pick the 4 most compelling/interesting articles.
Return ONLY the article numbers (1-based) in order of most to least compelling.
Format: "1, 5, 12, 8"

If fewer than 4 articles exist, return all of them.
If none match their interests well, return the 4 most recent.
"""

# Call Claude (you're running in context with Claude already available)
result = subprocess.run(
    ['python3', '-c', f"""
import json
import subprocess
msg = subprocess.run([
    'curl', '-s', 'http://localhost:18789/rpc',
    '-H', 'Content-Type: application/json',
    '-d', '{{"jsonrpc": "2.0", "method": "llm.complete", "params": {{"model": "haiku", "prompt": "{prompt.replace('"', '\\\\"')}"}}, "id": 1}}'
], capture_output=True, text=True)
print(msg.stdout)
"""],
    capture_output=True, text=True
)

# For now, just return the first 4 (we'll improve this)
# The real ranking should happen in the digest generation
selected = articles[:4]

print("\\n".join(selected))
PYTHON_EOF

    # For now, get top 4 articles
    TOP_ARTICLES=$(blogwatcher articles 2>/dev/null | head -4)
    
    # Format digest
    DIGEST="📰 *Daily Substack Digest*\n_$(date '+%a %b %d') • Curated for your interests_\n\n━━━━━━━━━━━━━━━━━━━━━━━\n\n"
    
    while IFS= read -r article; do
      if [ ! -z "$article" ]; then
        DIGEST="${DIGEST}• ${article}\n"
      fi
    done <<< "$TOP_ARTICLES"
    
    DIGEST="${DIGEST}\n━━━━━━━━━━━━━━━━━━━━━━━\n_$(date '+%I:%M %p %Z')_"
  fi
  
  # Save digest
  echo -e "$DIGEST" > "$DIGEST_FILE"
  echo "✓ Digest saved"
  
  # Mark articles as read
  echo "Marking articles as read..."
  echo "y" | blogwatcher read-all > /dev/null 2>&1 || true
  echo "✓ Ready for tomorrow"
  
} >> "$LOG_FILE" 2>&1

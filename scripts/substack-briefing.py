#!/usr/bin/env python3
"""
Substack Morning Briefing
Fetches RSS feeds from substack-feeds.json, filters last 24h, prints summary.
"""

import json
import sys
import time
import feedparser
from datetime import datetime, timezone, timedelta
from pathlib import Path
from email.utils import parsedate_to_datetime

WORKSPACE = Path(__file__).parent.parent
CONFIG_PATH = WORKSPACE / "substack-feeds.json"

def load_config():
    with open(CONFIG_PATH) as f:
        return json.load(f)

def fetch_new_posts(feeds, lookback_hours=24):
    cutoff = datetime.now(timezone.utc) - timedelta(hours=lookback_hours)
    results = []

    for feed in feeds:
        slug = feed["slug"]
        name = feed["name"]
        url = f"https://{slug}.substack.com/feed"

        try:
            parsed = feedparser.parse(url)
            for entry in parsed.entries:
                # Parse publish date
                pub = None
                if hasattr(entry, "published"):
                    try:
                        pub = parsedate_to_datetime(entry.published)
                    except Exception:
                        pass
                if pub is None:
                    continue

                if pub >= cutoff:
                    # Clean up description
                    summary = ""
                    if hasattr(entry, "summary"):
                        import re
                        summary = re.sub(r"<[^>]+>", "", entry.summary or "")
                        summary = " ".join(summary.split())
                        if len(summary) > 280:
                            summary = summary[:277] + "..."

                    results.append({
                        "author": name,
                        "title": entry.get("title", "Untitled"),
                        "url": entry.get("link", f"https://{slug}.substack.com"),
                        "published": pub.strftime("%b %d, %I:%M %p UTC"),
                        "summary": summary
                    })
        except Exception as e:
            sys.stderr.write(f"  [skip] {name}: {e}\n")
        
        time.sleep(0.3)  # be polite

    # Sort newest first
    results.sort(key=lambda x: x["published"], reverse=True)
    return results

def format_briefing(posts):
    if not posts:
        return None

    lines = [
        f"📰 *Substack Morning Briefing*",
        f"_{len(posts)} new post{'s' if len(posts) != 1 else ''} in the last 24h_\n"
    ]

    for p in posts:
        lines.append(f"*{p['author']}*")
        lines.append(f"[{p['title']}]({p['url']})")
        if p["summary"]:
            lines.append(f"_{p['summary']}_")
        lines.append(f"🕐 {p['published']}\n")

    return "\n".join(lines)

if __name__ == "__main__":
    config = load_config()
    posts = fetch_new_posts(config["feeds"], config["settings"]["lookback_hours"])

    briefing = format_briefing(posts)
    if briefing:
        print(briefing)
    else:
        print("EMPTY")

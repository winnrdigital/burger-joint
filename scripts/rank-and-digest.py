#!/usr/bin/env python3

"""
Substack Digest Curator - Direct RSS fetching
Fetches from 44 Substack feeds, ranks by relevance, saves digest.
"""

import subprocess
import json
import sys
import os
from datetime import datetime, timedelta
from pathlib import Path
import feedparser
import time
from concurrent.futures import ThreadPoolExecutor, as_completed

WORKSPACE = Path("/Users/merlinclawbot/.openclaw/workspace")
FEEDS_CONFIG = WORKSPACE / "config" / "substack-feeds.json"
READ_TRACKER = WORKSPACE / "logs" / "substack-read.json"
MSG_FILE = Path("/tmp/substack-digest-message.txt")

# Mike's core interests - for keyword ranking
INTEREST_KEYWORDS = [
    'terrain', 'béchamp', 'pasteur', 'health', 'sovereign', 'freedom',
    'decentralized', 'open source', 'alternative', 'pharma', 'vaccine',
    'law', 'autonomy', 'philosophy', 'consciousness', 'energy', 'science',
    'immunity', 'biology', 'disease', 'protocol', 'freedom', 'liberty',
    'proof', 'evidence', 'study', 'research', 'investigation'
]

def load_feeds():
    """Load Substack feed URLs from config"""
    if not FEEDS_CONFIG.exists():
        print(f"Error: {FEEDS_CONFIG} not found", file=sys.stderr)
        return []
    
    try:
        with open(FEEDS_CONFIG) as f:
            config = json.load(f)
        return config.get('feeds', [])
    except Exception as e:
        print(f"Error loading feeds config: {e}", file=sys.stderr)
        return []

def load_read_tracker():
    """Load previously read article IDs"""
    if not READ_TRACKER.exists():
        return set()
    
    try:
        with open(READ_TRACKER) as f:
            data = json.load(f)
        return set(data.get('read_ids', []))
    except Exception as e:
        print(f"Warning: couldn't load read tracker: {e}", file=sys.stderr)
        return set()

def save_read_tracker(read_ids):
    """Save read article IDs"""
    READ_TRACKER.parent.mkdir(parents=True, exist_ok=True)
    try:
        with open(READ_TRACKER, 'w') as f:
            json.dump({'read_ids': list(read_ids), 'last_updated': datetime.now().isoformat()}, f)
    except Exception as e:
        print(f"Warning: couldn't save read tracker: {e}", file=sys.stderr)

def is_from_yesterday(published_str):
    """Check if article was published yesterday (PST)"""
    if not published_str:
        return False
    
    try:
        # Parse published date
        pub_date = datetime.fromisoformat(published_str.replace('Z', '+00:00'))
        
        # Get yesterday's date range in PST
        now = datetime.now()
        yesterday = now - timedelta(days=1)
        yesterday_start = yesterday.replace(hour=0, minute=0, second=0, microsecond=0)
        yesterday_end = yesterday.replace(hour=23, minute=59, second=59, microsecond=999999)
        
        # Naive comparison (strip timezone for simplicity)
        pub_naive = pub_date.replace(tzinfo=None)
        
        return yesterday_start <= pub_naive <= yesterday_end
    except:
        return False

def fetch_feed(url, timeout=5):
    """Fetch and parse a single RSS feed, filtering to yesterday's articles only"""
    try:
        feed = feedparser.parse(url)
        entries = []
        
        for entry in feed.entries[:20]:  # Check more entries to find yesterday's posts
            # Only include articles from yesterday
            if not is_from_yesterday(entry.get('published', '')):
                continue
            
            article = {
                'id': entry.get('id', entry.get('link', '')),
                'title': entry.get('title', 'No title'),
                'link': entry.get('link', ''),
                'summary': entry.get('summary', ''),
                'published': entry.get('published', ''),
                'author': feed.feed.get('title', 'Unknown'),
            }
            entries.append(article)
        
        return entries
    except Exception as e:
        print(f"Warning: error fetching {url}: {e}", file=sys.stderr)
        return []

def fetch_all_feeds(feeds):
    """Fetch articles from all feeds in parallel"""
    articles = []
    
    print(f"Fetching {len(feeds)} feeds...")
    
    with ThreadPoolExecutor(max_workers=5) as executor:
        futures = {executor.submit(fetch_feed, url): url for url in feeds}
        completed = 0
        
        for future in as_completed(futures):
            completed += 1
            try:
                entries = future.result()
                articles.extend(entries)
                print(f"  [{completed}/{len(feeds)}] {len(entries)} articles")
            except Exception as e:
                print(f"  [{completed}/{len(feeds)}] Error: {e}", file=sys.stderr)
    
    return articles

def score_article(article):
    """Score article by keyword relevance to Mike's interests"""
    score = 0
    text = (article['title'] + ' ' + article['summary']).lower()
    
    for keyword in INTEREST_KEYWORDS:
        if keyword in text:
            score += 1
    
    # Weight title matches more heavily than summary
    title_text = article['title'].lower()
    for keyword in INTEREST_KEYWORDS:
        if keyword in title_text:
            score += 2  # Extra boost for title matches
    
    return score

def rank_articles(articles, read_ids, limit=4):
    """Filter unread articles and rank by relevance"""
    # Filter out already-read articles
    unread = [a for a in articles if a['id'] not in read_ids]
    
    if not unread:
        return []
    
    # Score and sort
    scored = [(a, score_article(a)) for a in unread]
    scored.sort(key=lambda x: x[1], reverse=True)
    
    # Return top articles
    return [a for a, score in scored[:limit]]

def clean_html(text):
    """Strip basic HTML tags from text"""
    import re
    text = re.sub(r'<[^>]+>', '', text)  # Remove HTML tags
    text = text.replace('&nbsp;', ' ')
    text = text.replace('&quot;', '"')
    text = text.replace('&amp;', '&')
    text = text.replace('&lt;', '<')
    text = text.replace('&gt;', '>')
    return text.strip()

def format_digest(articles, date_str=None):
    """Format articles into a Telegram digest message"""
    if not articles:
        return "📰 *Substack Digest*\n\nNo new articles in your feeds today."
    
    if date_str is None:
        now = datetime.now()
        date_str = now.strftime('%a %b %d')
        time_str = now.strftime('%I:%M %p')
    else:
        time_str = datetime.now().strftime('%I:%M %p')
    
    digest = f"📰 *Daily Substack Digest*\n"
    digest += f"_{date_str} • Top {len(articles)} most relevant_\n\n"
    digest += "━━━━━━━━━━━━━━━━━━━━━━━\n\n"
    
    for i, article in enumerate(articles, 1):
        author = article.get('author', 'Unknown').replace('*', '')[:40]
        title = article.get('title', 'No title')
        link = article.get('link', '')
        summary = article.get('summary', '')
        
        digest += f"{i}. *{title}*\n"
        digest += f"   _{author}_\n"
        
        if summary:
            # Clean HTML and truncate to ~200 chars
            clean_summary = clean_html(summary)
            if len(clean_summary) > 200:
                clean_summary = clean_summary[:197] + "…"
            digest += f"\n   {clean_summary}\n"
        
        if link:
            digest += f"\n   {link}\n"
        digest += "\n"
    
    digest += f"━━━━━━━━━━━━━━━━━━━━━━━\n"
    digest += f"_{time_str}_"
    
    return digest

def main():
    # Load feeds and read tracker
    feeds = load_feeds()
    read_ids = load_read_tracker()
    
    if not feeds:
        print("Error: No feeds configured", file=sys.stderr)
        digest = "⚠️ No feeds configured. Check config/substack-feeds.json"
        MSG_FILE.write_text(digest)
        return 1
    
    print(f"Feeds configured: {len(feeds)}")
    print(f"Filtering for articles from yesterday only...")
    
    # Fetch articles from yesterday only
    articles = fetch_all_feeds(feeds)
    print(f"Articles from yesterday: {len(articles)}")
    
    if not articles:
        print("No articles from yesterday found")
        digest = "📰 *Daily Substack Digest*\n\n_No new articles from yesterday in your feeds._"
        MSG_FILE.write_text(digest)
        return 0
    
    # Rank by relevance
    top_articles = rank_articles(articles, read_ids, limit=4)
    print(f"Top {len(top_articles)} most relevant articles selected")
    
    # Format digest
    digest = format_digest(top_articles)
    
    # Save for shell script to send
    MSG_FILE.write_text(digest)
    print("✓ Digest saved to message file")
    
    # Mark articles as read
    new_read_ids = read_ids.copy()
    for article in articles:
        new_read_ids.add(article['id'])
    save_read_tracker(new_read_ids)
    print(f"✓ {len(articles)} articles marked as read")
    
    # Print for logging
    print("\n" + digest)
    
    return 0

if __name__ == "__main__":
    sys.exit(main())

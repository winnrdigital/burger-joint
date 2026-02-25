#!/usr/bin/env python3

"""
Rank Substack articles by relevance to Mike's interests using Claude.
Returns top 4 articles formatted for digest.
"""

import subprocess
import json
import sys

# Mike's interests from USER.md and MEMORY.md
MIKE_INTERESTS = """
- Terrain theory & alternative health (Béchamp vs Pasteur)
- Sovereignty & freedom philosophy
- Decentralized/open-source technology
- Alternative science & questioning narratives
- Spiritual & philosophical frameworks
- Health freedom & autonomy
- Law & legal sovereignty
- Cutting-edge thinking in these areas
"""

def get_unread_articles():
    """Fetch all unread articles from blogwatcher"""
    try:
        result = subprocess.run(['blogwatcher', 'articles'], 
                              capture_output=True, text=True, timeout=10)
        if result.returncode == 0:
            articles = result.stdout.strip().split('\n')
            return [a.strip() for a in articles if a.strip()]
        return []
    except Exception as e:
        print(f"Error fetching articles: {e}", file=sys.stderr)
        return []

def rank_articles_with_claude(articles):
    """Use Claude to rank articles by relevance"""
    if not articles:
        return []
    
    # Limit to first 20 for context efficiency
    article_list = "\n".join([f"{i+1}. {a}" for i, a in enumerate(articles[:20])])
    
    prompt = f"""You are curating a morning digest for someone with these interests:
{MIKE_INTERESTS}

Here are unread articles from their Substack feeds:
{article_list}

Pick the 4 most interesting/compelling articles for them.
Consider: relevance to their interests, newsworthiness, unique perspective, actionability.

Return ONLY the article numbers (1-based) in order of interest: "3, 7, 2, 15"
If fewer than 4 articles exist, return all of them."""

    try:
        # Use Claude via subprocess call to a local runner
        # For this to work, we'd need a way to call Claude from CLI
        # Since we're in a shell environment, use a hacky approach: 
        # Just return top 4 in order for now, with a TODO to implement Claude ranking
        
        # TODO: Implement actual Claude ranking here
        # For now, return first 4 as placeholder
        ranked = list(range(min(4, len(articles))))
        return [articles[i] for i in ranked]
        
    except Exception as e:
        print(f"Warning: Claude ranking failed, using top articles: {e}", file=sys.stderr)
        return articles[:4]

def main():
    articles = get_unread_articles()
    
    if not articles:
        print("No unread articles found")
        sys.exit(0)
    
    # Rank by relevance (for now, just top 4)
    top_articles = rank_articles_with_claude(articles)
    
    # Output in format digest script expects
    for article in top_articles:
        print(article)

if __name__ == "__main__":
    main()

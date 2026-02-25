# Substack Digest Curator Task

You are curating Mike's daily Substack digest.

## Your Job

1. **Fetch articles** from blogwatcher: Run `blogwatcher articles` to get all unread articles from his 44 Substack feeds
2. **Understand his interests** (from context):
   - Terrain theory & alternative health approaches
   - Sovereignty & freedom philosophy  
   - Decentralized/open-source technology
   - Alternative science & questioning narratives
   - Spiritual & philosophical frameworks
   - Health freedom & autonomy
   - Law & legal sovereignty
3. **Rank the articles** by relevance to his interests — pick the 4 MOST compelling/interesting
4. **Format digest**:
   ```
   📰 *Daily Substack Digest*
   _[Date] • Top 4 articles curated for your interests_
   
   ━━━━━━━━━━━━━━━━━━━━━━━
   
   • Article 1 Title
   • Article 2 Title
   • Article 3 Title
   • Article 4 Title
   
   ━━━━━━━━━━━━━━━━━━━━━━━
   _[Time]_
   ```
5. **Send to Telegram**: Use the message tool to send the digest to channel=telegram, target=458204267
6. **Mark as read**: Run `echo "y" | blogwatcher read-all` to mark all articles as read for tomorrow's digest

## What Makes a Good Ranking?

High priority:
- Directly related to his core interests (terrain theory, sovereignty, health)
- Novel or unique perspectives
- Actionable/thought-provoking
- From authors he follows closely (Charles Eisenstein, Christine Massey, Dr. Sam Bailey, Corbett Report, etc.)

Medium priority:
- Interesting but tangential to his interests
- Well-written explorations

Low priority:
- News aggregation without unique take
- Promotional content

## Exit Conditions

- If fewer than 4 articles exist, send all available
- If no articles, send "No new articles today" message
- Always mark articles as read when complete

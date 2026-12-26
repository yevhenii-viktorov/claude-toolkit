---
name: viral-recipe
description: "Find what made the user's published posts work, from the numbers they recorded in their post queue, and what to try next. Use when the user says 'viral recipe', 'what worked' or 'which posts did best', or asks why a post did well or badly."
---

# viral-recipe

Compare the user's published posts by their recorded numbers, find what the posts that did well have in common, and turn it into a few things to try in the next drafts. Every number you show comes from the post queue; a count the user didn't record stays missing.

## 1. Load the posts

Call the post queue's `list_posts` tool with stage `published`, and `list_ideas` for each post's topic and notes. Run [`scripts/settled.jq`](scripts/settled.jq) on the posts JSON: `jq -r -f <skill dir>/scripts/settled.jq <file>`. If the tool result was saved to a file, run the script on that file; if it came inline, save it to a scratch file first. Columns:

- **status**: `settled` (has a snapshot captured on or after the day of `metricsAt`, when that platform's numbers mostly settle), `too-early` (only earlier snapshots) or `no-numbers`. Only settled posts are compared, each by its first settled snapshot.
- **eng_per_100_views**: likes plus replies per 100 views. Views measure reach; this measures how many readers reacted.
- **posted_utc** is in UTC; convert with the user's offset (`date +%z`) before saying anything about posting times.

## 2. Compare within each platform

X, LinkedIn, Reddit and Indie Hackers have different audiences and scales, so rank and compare posts only against the same platform. Within each platform:

- Rank settled posts by views and by eng_per_100_views. Name the best and the worst two on each, with their numbers.
- For every settled post, note its traits: hook type (the first line: a number, a quote they argue with, a confession, a how-to, a question, a story), topic (from the idea), length, link or no link, images, weekday and local hour, and whether it shared a result, an opinion, or asked for something.
- Look for traits the top posts share and the bottom posts lack. A pattern counts only when at least three posts show it and the gap is clear in the numbers; anything thinner is a hunch, and you say so.

This step is done when every settled post has its traits noted and every pattern you report names the posts behind it.

## 3. Report in the chat

1. One line on the data: how many published posts, how many settled per platform, and the posts that still need numbers (`too-early` and `no-numbers`, with the date to record each: the day of its `metricsAt`, or today if that has passed).
2. Per platform: the top and bottom posts with first line, views and eng_per_100_views.
3. The patterns, each with the posts behind it, and how far to trust it in plain words ("three posts, all on the same week, so it could be timing").
4. Two or three concrete things to try in the next drafts, each tied to a pattern ("open with a line people argue with, as posts 14 and 10 did").

If a finding should change how drafts are written, propose one line for the post queue's writing guide; the user decides whether it goes in.

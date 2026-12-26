---
name: fact-checker
description: "Check every factual claim in a draft, post or report against its original source. Use when the user says 'fact-check' or 'check the claims', and before a post or report with numbers, prices, dates, quotes or facts about other products goes out."
---

# fact-checker

Every checkable claim in the text gets a verdict backed by its original source. The text itself stays the writer's: you report and suggest fixes, you don't rewrite it.

## 1. List the claims

Go through the text sentence by sentence and pull out every claim a reader could check:

- numbers, percentages, counts, prices, dates, durations
- names and facts about companies, products, people, laws, studies
- what another product does, costs or lacks
- quotes and who said them
- superlatives and firsts ("the only", "the first", "most", "every")
- causes credited to a source ("a study found", "according to")

Split a sentence into one claim per fact and per subject: "Typefully costs $12 and has an MCP server" is two claims, and "Chrome, Safari and Recall only see pages you visit after you turn them on" is three. Leave out opinions and predictions. What the writer's own product does or costs counts as checkable when their public site states it. The writer's own experience and numbers (signups, revenue, what happened to them) are **ask the writer**, unless the user names a source for them (a database, a dashboard, a file): check them there.

The list is done when every number, name, date, quote and superlative in the text appears in it.

## 2. Check each claim at its source

- **Find the primary source**: the vendor's own pricing or docs page, the original study, the official statistics, the post where the quote first appeared. Blogs, aggregators and AI summaries only lead you to it.
- **Read the page itself**, not a search snippet. Use WebFetch, or a web-fetch subagent if you have no fetch tool. Search with WebSearch in standard mode, and switch to extended for niche, very recent or price and availability claims when standard comes back thin.
- **Quote the source**: the exact sentence or figure that settles the claim, with its link.
- **Primary source out of reach** (blocked, removed, behind a login): read an archived copy (Wayback Machine) or a faithful third-party copy, and say in the report which one you used.
- **Claims that something is missing** ("it doesn't read page text", "there's no free plan"): vendors rarely state what a product lacks. Settle them with the vendor's own description of what it does, such as a docs page listing what search matches. If the vendor is silent, the verdict is no source found, and the report suggests a hands-on test the writer can run.
- **Date matters**: prices, plans, features and counts change. Note when the source was published or last updated (or "no date shown" and the day you read it), and compare it to when the text was written.
- With more than about ten claims, check them in parallel subagents, a few claims each, and give each subagent these steps and verdicts.

## 3. Give each claim one verdict

| Verdict | Meaning |
|---|---|
| holds | the source says the same, at the same strength |
| wrong | the source says something else: give the correct value |
| outdated | it was true once; give today's value and when it changed |
| overstated | the source supports a weaker version ("can" became "does", "some" became "most", "one of" became "the only") |
| no source found | you searched and found nothing that settles it either way |
| ask the writer | only the writer knows it (see step 1) |

The check is done when every claim from step 1 has a verdict, and every verdict except the last two has a link and a quote.

## 4. Report

Start with one line: how many claims, how many hold, and which ones block publishing (wrong, outdated, overstated). Then the claims that need a change, blocking ones first and no source found after them, each as:

- the sentence from the text
- the verdict, the source quote and its link
- a fix that keeps the writer's wording and changes only the fact (for no source found: a softer wording the evidence does support, or the test that would settle it)

Then the claims that hold, one line each with their link. Then the "ask the writer" questions, one per claim. Leave the rest of the text alone.

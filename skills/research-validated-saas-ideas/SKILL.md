---
name: research-validated-saas-ideas
description: Find a ranked top 5 of self-serve SaaS ideas in already-validated markets, each winning on one visible edge over a paying incumbent, buildable in two weeks and priced $3 to $15/mo. Use when the user asks for validated SaaS ideas, asks what to build next, wants you to suggest or recommend any product idea, wants a fallback startup idea, or wants to apply the "better Linktree alternative" playbook. Not for judging one idea the user already has (solo-business-research) or for "expand this idea", which means imagining and challenging it with no scores or pricing.
---

# Validated SaaS ideas

Find ideas that follow one proven playbook: a solo founder built a better-looking Linktree alternative in two weeks, charged ~$5/mo and grew it to $31.5K MRR. The validation is the incumbent's paying customers plus searchable demand. Customer interviews are out of scope: the paid plan and the ads answer the question after launch.

An **edge** is the one thing you do better than the incumbent, visible in a screenshot or a one-line pitch: design, honest pricing, a removed paywall, speed, simplicity, privacy, an AI-native workflow, or a neglected segment.

## House rules for any product idea

- **Asked what to build, with no list requested:** bring one concrete idea first and its risks after it, checked against the rules below, and skip the ranked top 5. Do not answer whether they should build at all.
- **Standalone apps or SaaS only**, not marketplace plugins or add-ons. Customers come from channels a stranger can reach, never from people the user knows. Test demand for free before building.
- **Before recommending any idea**, check how many products already make the same promise (free ones included) and whether its sales channel fits the user's time and budget.

## 1. Set the frame

Collect these once, in one batched question, only if the conversation doesn't already answer them:

- Projects the founder already runs (exclude them and near-duplicates).
- Price band (default $3 to $15/mo main tier, plus a higher tier).
- Market (default English-speaking, global).

Hard filters every candidate must pass: self-serve signup with card or freemium; no enterprise sales, two-sided marketplace, heavy compliance (health data, money transmission, legal advice, abuse-heavy file hosting) or hardware; a credible v1 one engineer with agents can ship in two weeks; people already search for the category or the incumbent by name.

## 2. Hunt triggers first

Good candidates often come from a dated incumbent change: a price hike, a free plan cut, results or data moved behind the paywall, ads added (last 12 months), or a shutdown or acquisition by a cost-cutter (last 6 months; older ones are usually absorbed). Search for these before brainstorming. Queries and sources are in [references/sources.md](references/sources.md).

Read the whole change before using it: who it applies to (new accounts only, or existing customers), what got looser in exchange, and what free users still get. A trigger that only touches new accounts, or that loosened the main use, is weak.

## 3. Build the long list

At least 15 candidates. Seed from the triggers, then from categories with a known indie success. Write each as `<category> (<incumbent>): <edge>`.

## 4. Gather evidence

For every candidate that survives a first glance, collect and cite:

- **Incumbent proof**: revenue, paying accounts or traffic, current prices read from the vendor's own pricing page.
- **Indie proof**: a small or solo product making money in the same category. Payment-verified (TrustMRR) beats founder-published open metrics, which beat self-reported posts, which beat estimators.
- **Search**: volume and CPC for the exact ad terms, recent and for the target market. Use a real keyword source; generic web search does not return these. Record a missing value as missing and score it as uncertainty, never as zero or as a guess.
- **Same promise**: how many products, free ones included, already make the same promise to the same buyer. Link them.
- **Complaints**: recurring themes in reviews, forums and the incumbent's own community. Quote people word for word with a link; vendor blogs and "alternatives" listicles don't count.
- **Shipped check**: search the incumbent's and top challengers' help docs for your exact edge. If it already ships, the edge is gone.

Tag every claim **VERIFIED** (with URL, and say when it's only a vendor claim) or **ESTIMATE**. Treat revenue estimators (GetLatka, Growjo, Similarweb bands) as order-of-magnitude at best.

## 5. Run the gates

- **Payback ceiling.** Max cost per paying user = `price × 0.85 × 3` (3-month payback). Max CPC = that × click-to-paid rate. 4% is a default upper bound for cold search traffic on freemium; replace it with measured data once the product runs. At 4% that is ~$0.51 per click at $5/mo and ~$0.92 at $9/mo. If the head term costs far more, ads are a capped test on exact-match long-tail and "alternative" terms, and growth has to come from elsewhere. For one-off purchases, require first-purchase revenue ≥ ad spend instead.
- **Loop.** Does each use show the product to people who don't have it yet (a public page, a sheet participants open, a card signers see, an email footer, a join screen)? The loop is what makes a $5 price work when clicks are expensive. No loop means retention and SEO have to carry it.
- **Free killer.** A polished free product that already delivers this edge to the target buyer's exact workflow (check its plan limits) cuts the candidate. A free product without the edge is competition, scored under C.
- **Commodity risk.** Could ChatGPT, Canva, or the incumbent itself remove the edge in one release?
- **Cost to serve.** Estimate the monthly cost of one paying user: hosting, storage, AI or API calls, email, and payment fees (a fixed per-payment fee is a big share of a $3 to $5 price). It has to fit inside `price × 0.85` with clear room left. When AI or storage cost grows with use, say where the free and main tiers cap it, or cut the candidate.
- **Channel fit.** The first channels must fit one person's evenings and a near-zero budget. Free channels (the loop, SEO, communities, launch sites) come first; paid ads are an option the user chooses, never the plan.

## 6. Score and cut to 5

Score 1 to 5 per criterion, weights in brackets: demand proof (×2), edge clarity (×2), two-week build (×1.5), search fit and payback (×1.5), retention (×1), loop (×1), competition (×1), commodity safety (×1). Max 55. Demand proof scores 5 only with VERIFIED revenue, and 4 at most without indie proof in the category. Show the full long list as one table, and give each row one plain line on why it ranks where it does; a score never appears on its own. Break ties toward the stronger indie proof tier, then a fresher trigger. When the top scores sit within a few points, say so and choose by stated reasons.

## 7. Write the output

For each of the top 5:

- One-line pitch, and the edge as a screenshot description.
- Incumbent and indie evidence with URLs and tags.
- Two-week MVP: must-haves only, plus what is out of v1.
- Pricing: free / main / higher tier.
- First three channels, free ones first. If search ads are worth testing later, list the exact keywords as an option.
- Biggest risks.
- Kill criteria, two kinds. Channel kill: paid-channel cost per paying user above the step 5 ceiling (for one-off purchases, first-purchase revenue below ad spend) means stop ads. Product kill: paying users or MRR below a number by a date, counting all channels; measure retention only on cohorts old enough to qualify.

End with a human check list: the search volumes and CPCs a person must confirm in Google Keyword Planner (it needs a Google Ads account) before any ad spend.

Then give a single pick with the reason, a runner-up, and an "also considered" table with one-line reasons for each cut. If the pick has no indie proof, say so in the pick paragraph.

Write the output as one self-contained HTML page that opens with the pick (use the `to-html` skill if it's installed). Save it where the user keeps research; ask if you don't know. Create a new repo only when the user asks for one.

## Council runs

If the user asks for a council, give each delegate this skill's steps 1 to 7 as the brief, with the step 6 rubric as is, and keep them independent. Expect different top 5s: models search different corners. When you merge, rescore every candidate on the one rubric, rank by evidence and the gates, not by vote count, publish the scored table, and show where they disagreed. A review round on the merge catches overstated triggers and math slips.

## After the pick

The rest of the playbook, for when the user starts building: two-week time box; show it to potential users ("do you want to use it?"); fix; launch on Product Hunt; add the cheap paid plan, then a higher tier, and test a price raise later ($4 to $5 added ~$5K MRR for the original founder); test Google search ads; switch channels when one stops working. Check the kill criteria on their dates.

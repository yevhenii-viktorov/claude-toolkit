---
name: solo-business-research
description: "Judge one product idea for a solo, bootstrapped builder: worth building, a 4-8 week MVP, paying users without ad spend. Use for 'should I build this', 'build, kill or pivot', MVP scope, a validation plan, first 100 users, or one section of these. Not for founders raising money (business-research), a ranked list of new ideas (research-validated-saas-ideas), or 'expand this idea', which means imagining and challenging it with no verdict, scores or validation plan."
---

# Solo-Builder Product Research Skill

A 13-section playbook for deciding whether a software product idea is worth a solo builder's time. Optimizes for: bootstrapped execution, fast validation, low burn, founder capacity, and shipping in weeks not quarters.

## When to use this vs. `business-research`

| Signal | Use this skill | Use `business-research` |
|--------|---------------|-------------------------|
| Audience | Solo / indie / bootstrapped | VC-track / raising money |
| Time horizon | 4–8 week MVP, profitable in months | Multi-quarter milestones, Series Seed in 18 mo |
| Output style | Brutal practical, no startup theater | YC-application style, traction-led |
| Key questions | "Can I build this in 6 weeks?" "First 100 users?" | "What's my LTV/CAC?" "What's the ask?" |
| Default growth assumption | Zero ad spend until PMF | Paid acquisition tested early |

If the user is unclear, ask one question: *"Are you bootstrapping or planning to raise?"* Then pick.

## How to use this skill

1. **Read `references/playbook.md` for the full 13 sections.** The summaries below are pointers, not the spec.
2. **Read `references/standards.md` for cross-cutting output rules** — banned buzzwords, evidence tags, table formatting, kill thresholds.
3. **Research first, then ask only what only the user knows.** Competitors, prices, complaints and market facts are yours to find. The user is asked, in one batched question, only for what no search can answer: their hours, budget, audience, what they've already built. Details in `references/inputs.md`.
4. **Decide scope before running.**
   - User said "run the full pass" or similar → run all 13 sections into one page (see "Output format defaults").
   - User asked for one section ("just the MVP scope", "what's my risk register?") → run only that section, output inline unless long.
   - User is mid-build and wants validation only → run sections 11, 12, 13 (Risk / Validation / Recommendation).
5. **Be brutal but practical.** This skill exists because most idea critiques are either too soft (sycophantic LLM) or too theatrical (fake VC meanness). Be the third thing: a friend who has shipped 5 SaaS products and tells you the truth.

## The 13 sections

| # | Section | Decides... |
|---|---------|-----------|
| 1 | Market Reality | Is the market growing, reachable by one person, big enough? |
| 2 | Competitor Reverse Engineering | Who's already doing it, how, with what gaps? |
| 3 | Underserved Segment Discovery | Where can a solo builder win? |
| 4 | Solo-Builder Brutal Critique | Why might this fail under solo constraints? |
| 5 | Business Model Analysis | What pricing model fits the product + founder? |
| 6 | Unit Economics & Cost Reality | Will it actually make money at scale? |
| 7 | 3-Year Financial Projection | When does it break even? When can the founder quit their job? |
| 8 | GTM Stress Test | Which channels actually work for one person, no ad budget? |
| 9 | MVP Scope & Build Plan | What's the smallest possible thing to ship? |
| 10 | Differentiation Strategy | How to position so customers pick you over incumbents? |
| 11 | Risk Register | What could kill this, what's the early warning? |
| 12 | Validation Plan | What 30 days of work would tell you if this is real? |
| 13 | Build / Kill / Pivot Recommendation | The verdict. |

When running the full pass, output sections in this order — earlier sections feed later ones.

## Cross-cutting rules (apply to every section)

These are what separate this skill from a generic AI response. Full detail in `references/standards.md`. Highlights:

- **Tag every claim**: VERIFIED FACT / ESTIMATE / ASSUMPTION / DECISION / RISK / VALIDATION-METHOD. The user explicitly asked for this — it's the core epistemic discipline of the skill.
- **No VC theater**: No "disrupt", no "10x", no "billion-dollar TAM" framing. The audience is solo builders deciding what to build next month.
- **Tables over prose**: The user specified table-heavy output. Default to tables for any comparative or structured info.
- **Solo-builder constraints are first-class**: Every recommendation has to pass the "can one person actually do this with limited weekly hours and ~$X/month budget" filter.
- **Kill criteria stated upfront**: Don't hedge. If the idea fails the brutal critique, say so. If a channel is a waste at this stage, say WASTE. If a feature shouldn't be built, say NEVER.

## Output format defaults

- **Full pass**: one self-contained HTML page (use the `to-html` skill if it's installed). It opens with the summary from the playbook's closing requirement, verdict first, then the 13 sections in order. Save it where the user names; if they named no place, ask. Never write the result as loose `.md` files.
- **Single section**: in chat. If it runs past ~80 lines, make it the same kind of HTML page.
- **Financial projections (section 7)**: Offer `.xlsx` output via the xlsx skill if available.
- **Validation plan (section 12)**: Always end with a clear day-by-day calendar + the decision rule (build / kill / pivot at end of 30 days).

## When the user has skipped sections in their inputs

Don't fabricate, and don't skip what research can fill. Missing competitors: find them (playbook section 2). Missing price: section 5 proposes three. Skip a section only when it needs a fact only the user has and `references/inputs.md` gives no default for it; list what's missing and why. A partial honest output beats a complete fabricated one.

## When the user pushes back on the verdict

If section 13 says "kill" and the user disagrees, don't reverse the verdict to please them. Re-examine the specific claim they're disputing, update if they have new info, otherwise hold the line and explain the threshold you'd need to see crossed to change the recommendation.

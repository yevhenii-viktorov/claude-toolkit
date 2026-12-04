# Sources and queries

What produced real evidence in a three-model research run (December 2026), and what was noise.

## Triggers (step 2)

- Price-change trackers: PriceHiked (pricehiked.com), PricingSaaS (pricingsaas.com), PricePulse. Check accuracy against the vendor page.
- `<incumbent> price increase <year> backlash alternative`. Evidence lands on LowEndTalk, dev.to "I built an alternative" posts, Fstoppers-style trade press, and the incumbent's own community forum.
- The incumbent's help center: free-plan pages ("what is included in the free account") state limits in the vendor's own words, often with an effective date.
- Shutdowns and acquisitions: AlternativeTo news, TechCrunch.

## Revenue

| Source | Use | Reliability |
|---|---|---|
| TrustMRR (`trustmrr <category>`) | Payment-verified MRR for small players; shows ceiling and floor ($179 MRR is a saturation warning) | High, but open the listing directly and check the verified badge; search summaries mix up rows |
| Open-metrics / open-startup pages (`"<vendor> open startup"`, `"<vendor> paying accounts"`) | Founder-published MRR and account counts | Medium-high: founder-published, not payment-verified |
| Indie Hackers milestone posts (`indiehackers.com/product/<name>`) | Dated founder-reported MRR | Medium-high |
| Starter Story, Superframeworks, First MRR case studies | Revenue plus main acquisition channel | Medium, secondhand; check dates |
| GetLatka, Growjo, ZoomInfo, LeadIQ, Similarweb bands | Order of magnitude only | Low: disagree by 10×, some values are templates |

## Pricing

Read the vendor's pricing page directly (`site:<vendor> pricing`). G2, Capterra and GetApp pricing is often stale and inconsistent; use them for complaint quotes instead.

## Search volume and CPC

- Generic web search does not return keyword volumes; queries come back as "use Keyword Planner".
- Usable: Google Keyword Planner (best, needs an Ads account), SEOData keyword API (`api.seodata.dev/v1/keyword?q=<kw>&country=us`, dated estimates; zero rows mean missing data, not zero demand), Semrush public overview pages (`semrush.com/website/<domain>/overview`, including `cw.` and `tr.` mirrors) for brand volume, CPC, traffic and referral mix, RankHero keyword pages (`rankhero.com/keywords/<kw>`) for head terms.
- Referral mix hints at a loop: a large mail.google.com share suggests invite emails do the distribution. It does not prove organizers convert.
- Many small vendors publishing "<incumbent> alternative" pages suggests the keyword is worth targeting. It does not prove profitable acquisition.

## Complaints and shipped features

- Capterra, GetApp, Trustpilot and browser add-on 1-star reviews: reliable for recurring themes.
- Reddit: appending "reddit" to a web query surfaces little; search Reddit directly or use `"<incumbent> alternative" site:reddit.com`.
- `site:<help domain> <exact edge workflow>` finds features the incumbent or a challenger already shipped.

## Noise

- "Best X alternatives <year>" listicles: written by competitors and self-contradictory. Use them only to count vendors.
- Install and revenue estimates from app-intelligence sites: low confidence.

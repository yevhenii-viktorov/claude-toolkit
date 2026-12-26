---
worth: yes
where: skills/research-validated-saas-ideas/references/sources.md:26
added: 2026-12-26
---
# research-validated-saas-ideas: sources list misses Google Trends and the sites that block us

Tested from the Mac on 2026-12-26 while setting up a weekly idea check. Priority: medium. Until this is added, every
idea search repeats the same trial and error. Left out then because the task was the weekly check, not the skill.

What the sources file should say:

- **Google Trends works without a key**, unofficially: fetch `trends.google.com/trends/explore` once to get a cookie (it
  may answer 429, the cookie still counts), call `/trends/api/explore`, then `/trends/api/widgetdata/multiline` with the
  TIMESERIES token. Space calls 3 to 4 seconds apart. The official API is still by application. Trends shows direction, not
  size.
- **seodata.dev**: 20 lookups a day without a key. Volume 0 also comes back for keywords it has no data on, so read it as
  unknown. Singular and plural differ a lot ("linktree alternative" 480, "linktree alternatives" 9,900).
- **Count only "X alternative" keywords as buyer demand.** A category term ("time tracking software", 14,800) passes any idea.
- **Google autocomplete** works: `suggestqueries.google.com/complete/search?client=firefox&q=...`.
- **pricehiked.com/llms.txt** lists recent hikes in plain text with stable IDs. On 2026-12-26 its newest was from Nov 12.
- **Blocked for scripts:** Reddit, G2, Capterra and the Wayback Machine's index (403 or 404). The Arctic Shift Reddit
  archive looped on redirects that day, though it worked in November.

A working script exists on the Mac, outside this repo:
`~/.t3/scratch/2026-12-26-how-to-properly-investigate-ponential-8ca8be43/saas-signals.sh` (`numbers "keyword"...` prints volume,
click price and the 5-year trend). The T3 scheduled task "Weekly SaaS idea check" uses it, so copy it, don't move it.

Settled by: sources.md updated, and the skill's search step getting its numbers from a copy of the script's `numbers` command.

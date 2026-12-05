---
worth: yes
added: 2026-12-05
---
# root CLAUDE.md and brainstorm skill lack upstream credit

A read-only review on 2026-12-05 found two items whose sources the README doesn't credit:

- **Root `CLAUDE.md`** came in as a paste in commit `397f3ea`. Its structure and wording (the "Tradeoff" line,
  Think Before Coding / Simplicity First / Surgical Changes, the closing "working if" line) match
  [forrestchang/andrej-karpathy-skills](https://github.com/forrestchang/andrej-karpathy-skills) (MIT). Compare
  with upstream; if it matches, credit it in the README and keep its copyright notice.
- **`skills/brainstorm`** is labeled "original" in the README, but its `.planning/BRIEF.md`, `ROADMAP.md` and
  `phases/XX-YY-PLAN.md`/`SUMMARY.md` templates follow glittercowboy/taches-cc-resources' create-plans, and
  `SKILL.md` lines 21-22 ("one question at a time, multiple choice preferred", 200-300 word summaries) echo
  obra/superpowers' brainstorming skill. Relabel it "based on" and add the upstream LICENSE if text was copied.

Public promotion of the repo is on hold until both are settled, since a launch invites exactly this check.

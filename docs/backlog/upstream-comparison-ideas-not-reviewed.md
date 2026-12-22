---
worth: later
added: 2026-12-22
---
# Ideas from the phuryn/product-engineering comparison that were never reviewed

On 2026-12-10 the toolkit was compared with github.com/phuryn/product-engineering. The Tier 1 items were applied in December 2026; these were found but never discussed with the owner. Priority: low.

- Go and Java reviews: a cross-boundary pass (requested vs applied value, correlation keys, absent/empty/zero/false, DTO drift, checks that can't fail); findings need a feasible trigger and must survive one refutation; Go's `review-diff.md` bans pre-existing findings outright where Java allows ones the diff made worse.
- A stop rule for patching one mechanism: after two rounds of findings in a row, step back (babysit-pr; sol-loop if kept).
- `babysit-pr`: call a failure a flake only with evidence, and never rerun until green.
- `full-send`: name every CI suite that didn't run locally.
- `debug-like-expert`: after two fixes that pass but don't fix the symptom, check you're running your own build.
- `writing-shape`, `writing-beats`: keep the writer's sentences instead of paraphrasing; `writing-fragments`: mark which fragments the agent proposed.
- `whats-next` and `handoff`: check the disk before writing; make sure the environment section doesn't invite secrets.
- `file-pr`: use `gh pr create --body-file` (backticks in a double-quoted body run as commands) and check `git diff --stat` for stray files.
- Review output: list "Unresolved" and "Not examined", never just "clean".
- A small checker (Go or shell) for skill name, description length and the openai.yaml rule.
- `brainstorm`: search for what exists today before asking the user.
- Research: a value curve per pick in saas-ideas; one beachhead in solo; TAM/SAM/SOM only with a source; check the terms of any API the edge depends on.
- CLAUDE.md §6: no semicolons as dash substitutes, keep stated certainty.

Unknown that settles worth: which of these the owner wants; most are one-line skill edits once chosen.

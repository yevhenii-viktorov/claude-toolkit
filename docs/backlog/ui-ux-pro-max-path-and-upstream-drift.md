---
worth: yes
where: skills/ui-ux-pro-max/SKILL.md:54
added: 2026-12-22
---
# ui-ux-pro-max script path only works inside a project, and the copy is behind upstream

The skill runs `python3 .claude/skills/ui-ux-pro-max/scripts/search.py`, a path relative to the project, so it fails when the skill lives in `~/.claude/skills` (as the toolkit installs it). The copy also lags nextlevelbuilder/ui-ux-pro-max-skill (50 styles here against 79 upstream in December 2026), and the file uses CRLF line endings, which tripped a frontmatter check that assumes LF (Claude Code itself loads it fine). Priority: low.

It is still used: Codex opened it as a file on 2026-12-12 (see skills-with-no-recorded-use.md), so the path matters there too.

---
worth: yes
added: 2026-12-05
---
# README and install.sh assume the owner, not a stranger

Polish found in the same 2026-12-05 review, before pointing new users at the repo:

- README has no uninstall steps and no requirements list (`gh`, `python3`, a second model provider for
  `council`, review bots for `babysit-pr`).
- README should say up front which skills act without confirmation: `full-send` merges a PR unattended;
  `full-stop`, `full-send` and `modernize` force-push with lease; `council` repeats paid reviews until every
  delegate is satisfied.
- `install.sh:7` backs up replaced files into `~/.Trash` on macOS, so emptying the Trash loses them. It also
  installs every skill globally, prepends this repo's personal rules (no em dashes, Makefile preference) to
  `~/.claude/CLAUDE.md`, and replaces `~/.codex/AGENTS.md` with a link. Say so in the README or make it opt-in.
- Consider dropping `grilling-old` and `grill-me-old` from the public install.
- `skills/business-research/SKILL.md:3` calls it a "battle-tested 7-prompt playbook"; credit the source if the
  prompts came from someone else's post.
- `skills/java-code-style` names a specific upstream project's formatting (lines 3 and 13); decide whether to
  keep that reference.
- Some `docs/backlog/` items read as private notes; reword or keep that in mind.

The `/workflow:backlog` command name is tracked separately in `backlog-skill-upstream-command-name.md`.

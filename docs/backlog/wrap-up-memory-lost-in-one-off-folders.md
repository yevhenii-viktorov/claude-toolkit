---
worth: yes
where: skills/wrap-up/SKILL.md:43
added: 2026-11-30
---
# wrap-up memory items are lost in one-off folders

wrap-up's `memory` destination writes through the host's memory system. In Claude Code that memory is scoped to
the working folder (`~/.claude/projects/<cwd slug>/memory/`), so in a throwaway folder such as a T3 Code scratch
thread, a saved correction or preference is never loaded by any later session. Found on the first real
`/wrap-up` run, in a scratch thread. Deferred because the fix is a design decision: where a lasting preference
should go instead (the machine's `~/.claude/CLAUDE.md`, the shared toolkit `CLAUDE.md`, or memory only when the
folder is a real project), and how wrap-up tells the cases apart.

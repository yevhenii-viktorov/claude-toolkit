---
worth: later
where: CLAUDE.md:114
added: 2026-12-19
---
# fallback if the shorter-reply rule doesn't hold

Commit 9e6c4fa (2026-12-19) made replies shorter through CLAUDE.md alone. In §7 Reply shape the default is now 3 to 8 lines with no recap, and failures and risks always stay. "Needs attention" is limited to items that would cost time, money or data, the standing backlog offer is gone, and plans are only required for tasks of three or more steps. Codex reads the same file through the `~/.codex/AGENTS.md` symlink. The user asked for this because long agent output was slowing down their work.

Measured on 2026-12-30 across three machines: 54% of replies ran over 8 lines before the rule, 28% after it (215 of 764, closing sections not counted). Eight of the user's corrections were about long or hard-to-read replies in threads that already had the rule. In a small trial, a stricter wording ("8 lines at most, count before you send") showed no clear gain, so rewording again is unlikely to help much. The reply format changed on 2027-01-02, so measure once more before choosing a fallback.

Still unknown: whether a CLAUDE.md rule is enough by itself. If replies are still too long after a few weeks of use:

- Claude: add an output style file in `~/.claude/output-styles/` and make it the default. It changes the system prompt directly, so it holds more firmly than a CLAUDE.md line, but it only applies to Claude.
- Codex: set `model_verbosity = "low"` in `~/.codex/config.toml` (that file doesn't exist on the media server yet). Check the key is still supported before relying on it.

Settled when the user says reply length is fine (then delete this item), or when one of the two fallbacks is in place and the user is happy with it.

---
worth: yes
where: skills/wrap-up/transcripts.md:25
added: 2026-11-30
---
# wrap-up transcript recipes rest on three unverified assumptions

`transcripts.md` tells the wrap-up subagent how to find and cut a compacted session's transcript. The Claude Code
recipe was tested on real compacted sessions, but three parts were written without being observed:

- Codex compaction: the recipe cuts at the last `"type":"compacted"` line. That record type was found only as a
  string in the Codex binary; no local rollout has ever contained one, so the field name and whether earlier
  lines survive are guesses.
- `CLAUDE_CODE_SESSION_ID` was only seen in sessions launched from T3 Code (`CLAUDE_CODE_ENTRYPOINT=t3-code`);
  whether a plain terminal session sets it is unknown. The newest-`.jsonl` fallback covers it if not.
- `CODEX_THREAD_ID` was found only as a string in the Codex binary, never in a live Codex shell's environment.

Settled by running `env` and one compaction in a plain-terminal Claude Code session and in a Codex session, then
fixing whichever recipe is wrong.

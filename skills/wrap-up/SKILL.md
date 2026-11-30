---
name: wrap-up
description: Close out the current conversation: finish, capture or drop every loose end, including actions on the thread itself.
argument-hint: "Anything specific to make sure is captured?"
disable-model-invocation: true
---

# Wrap up

Close out this conversation so nothing in it is lost when it ends. Every **loose end** leaves with a disposition: done now, captured somewhere durable, or dropped on purpose. If the user passed arguments, treat them as loose ends that must appear in the list.

## 1. Sweep

Reread the whole conversation from the first message, and list every loose end:

- work asked for or promised that is unfinished, or finished but unverified (tests not run, change never tried)
- side findings: a bug, smell or risk that was noticed and left alone
- ideas, follow-ups, and "later" or "out of scope" remarks, from the user or from you
- open questions and decisions still waiting on the user
- state left behind: uncommitted or unpushed changes, branches and worktrees, background processes, subagents, PR watches, scheduled tasks, temp files
- the conversation itself: a title that no longer fits, a thread to settle or archive, work that should continue in a fresh session, a lasting preference worth remembering

Check the state items against the environment, not memory: `git status`, unpushed commits, and the background work you started.

Done when every turn has been read and each loose end is one line in your list.

## 2. Nothing left

If the list is empty, say so in two lines at most, naming what you checked, and stop.

## 3. Propose

Print the list as ordinary output, numbered, one line per item: what it is, its recommended destination, and why.

- **do now**: small enough to finish here (commit, push, stop a server, delete a temp file, run the missing test)
- **backlog**: real repo work that is not happening now, via the `backlog` skill. It needs a Git repo the item belongs to; when the work happened outside one, name the repo or recommend **note**.
- **note**: an idea, plan or research result worth keeping outside a repo, via `obsidian-idea`
- **session**: an action on the conversation itself: rename, settle or archive the thread with the host's thread tools, hand unfinished work to a fresh session with `handoff`, save a lasting preference to memory
- **drop**: not worth keeping; the reason is part of the line

Route to any other skill or tool this session lists when it fits better, such as an issue tracker or a todo list. When a destination's skill or tool is missing from the session, say so and recommend another destination.

Then ask with **AskUserQuestion**, recommended option first: apply every recommendation as proposed, or decide per item. Per item, ask one question per item, four per call, until every item has an answer.

## 4. Route

Carry out only what the user approved:

- **do now**: do it and verify it.
- **backlog**: invoke the `backlog` skill once with all backlog items; it owns the item format, branch check, dedupe and commit offer.
- **note**: invoke the notes skill, one note per idea.
- **session**: run the thread action, handoff or memory write. Do these last, after everything else is captured.
- **drop**: nothing to do.

Write every captured item for a reader who never saw this conversation: what it is, where it lives, why it was left, and what would settle it.

## 5. Report

End with a short ledger: each item and where it went (file path, link, or "done" / "dropped"), plus anything the user chose to leave open. When the ledger has nothing open, say the conversation is safe to close.

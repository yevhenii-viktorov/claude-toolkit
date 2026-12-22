---
name: wrap-up
description: "Close out the current conversation: find every loose end, then finish, capture or drop each one."
argument-hint: "Anything that must be captured?"
disable-model-invocation: true
---

# Wrap up

Close out this conversation so nothing in it is lost when it ends. Every **loose end** leaves with a destination the user approved. Anything named in the arguments is a loose end that must appear in the list.

The thread belongs to the user: leave its title and state as they are. "We are done here." is how you tell them it is safe to settle.

## 1. Sweep

List every loose end in the conversation, from the first message:

- work asked for or promised that is unfinished, or finished but unverified (tests not run, change never tried)
- side findings: a bug, smell or risk that was noticed and left alone
- ideas, follow-ups, and "later" or "out of scope" remarks, from the user or from you
- open questions and decisions still waiting on the user
- state left behind: uncommitted or unpushed changes, branches and worktrees, background processes, subagents and delegated tasks, PR watches, scheduled tasks, temp files. Check these against the environment, not memory.
- the conversation itself: context worth carrying into a fresh session, a correction or preference worth remembering

**Compacted conversations.** When part of this conversation survives only as a compaction summary, dispatch a subagent to read the transcript before the last compaction, following [transcripts.md](transcripts.md). It returns one line per candidate loose end, with a short quote and whether that same part already resolved it. Merge its lines into your list, dropping any you can see were resolved after the compaction.

Done when every turn has been accounted for and each loose end is one line in your list.

## 2. Nothing left

If the list is empty, say in one line what you checked, then end with "We are done here."

## 3. Propose

Show the user the list as tables, one per kind of loose end from step 1, under a bold heading: **Unfinished work**, **Side findings**, **Ideas**, **Open questions**, **Left running**, **This conversation**. Leave out a kind with no items. Number items across all tables, so each number names one item. Every table has these columns:

| # | Item | Goes to | If skipped |
|---|---|---|---|

- Item: what it is and where it lives (repo, file, branch, PR, process). Add the effort only when it is more than minutes, and the risk of the closing action when it is not trivial (a push others will see, deleting something unrecoverable).
- Goes to: the destination. Add why only when it is not obvious, such as the reason for a drop.
- If skipped: a few plain words on what happens if the user ignores it ("other machines never get the rule", "nothing breaks").

Give each item a priority for your own use: high, medium or low, by what it costs if it is lost or left. Sort each table by it, highest first, and carry it into whatever you capture (backlog item, note, handoff), so a later agent can triage. Keep the word out of the tables: the If skipped column is how the user sees it.

Text written before a tool call may reach the user only as a one-line summary, so show the list with a tool that displays text verbatim mid-turn where the session has one (in T3 Code, `send_to_user`); otherwise print it as ordinary output.

| Destination | Use for | How |
|---|---|---|
| do now | a mechanical closer with no design decision, minutes of work: commit, push, stop a server, delete a temp file, run a skipped test | here and now; the line names the exact action and target ("push `main` to `origin`") |
| backlog | real repo work that is not happening now | `backlog` skill, once per repo; needs the Git repo the item belongs to |
| note | an idea, plan or research result worth keeping outside a repo | `obsidian-idea` skill, one note per idea |
| handoff | unfinished work whose context would be lost, to continue in a fresh session the user starts | `handoff` skill |
| rule | a correction to how you work or a stated preference that applies beyond this folder; nothing the user's CLAUDE.md already says | propose the exact line for the user's global `CLAUDE.md` (the file every session loads, or the file it imports); once approved, add it, then commit and push if that file lives in a repo |
| memory | a non-obvious fact about this folder's own project that future sessions here need, only when the folder is a real project and not a scratch or one-off folder; nothing that only mattered here or that the repo or CLAUDE.md already records | the host's memory system, under its own rules; a host without one has no memory destination |
| drop | not worth keeping | nothing; the reason goes on the line |

Use any other capture skill or tool this session lists when it fits better than the table, such as an issue tracker or a todo list. When a destination's skill or tool is missing from the session, say so and pick another.

An item you cannot route confidently gets `?` instead of a destination.

Then ask with AskUserQuestion, or a plain numbered question where the host has no such tool. The question dialog may be all the user sees, so make every question self-contained: the main question names each item by number, short label and destination, and a per-item question names its item and proposed destination.

- **Apply all as proposed** (recommended): covers every item that has a destination.
- **Decide per item**: one question per item, four per call, until every item has an answer.
- **Cancel**

Each `?` item gets its own question listing its likely destinations, whatever the answer above.

## 4. Route

Carry out only approved items, in this order:

1. **do now**: commits and pushes first, so the index is clean when `backlog` stages its own files. Approving the line is the permission, including for a push or anything else other people will see. When one fails, stop that item, report the failure, and ask again where it goes: fixing it is new work.
2. **backlog**: one `backlog` invocation per repo with all of that repo's items; it owns the item format, branch check, dedupe and commit offer.
3. **note**
4. **rule**
5. **memory**
6. **handoff** last, so the document reflects how everything else ended.

Write every captured item for a reader who never saw this conversation: what it is, where it lives, why it was left, and what would settle it.

## 5. Report

End with the same tables, with a Result column in place of If skipped: the file path, link, "done" or "dropped". Name anything still open. When nothing is open, the last line is exactly:

We are done here.

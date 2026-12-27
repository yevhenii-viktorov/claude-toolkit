---
name: catch-up
description: 'Catch the user up on where a thread stands, rebuilt from its full transcript rather than from memory, which compaction cuts. Use it, instead of answering from memory, whenever the user asks where this thread or another one they point to stands, in any language: "catch me up (on this)", "where are we", "where were we", "what did I miss", "recap", "remind me what we''re doing", "I lost track".'
---

# Catch up

Rebuild where a thread stands from **the record**, its full transcript, rather than from memory or a compaction summary. The user and you come out with one shared picture and carry on in the same thread.

The main thread stays light: it never reads the record itself. Subagents read it in slices, and only the brief comes back here.

## 1. Measure

The thread is this one, unless the user points to another (a link, id or title). For another thread, look up its working folder and start time with the host's thread tools (in T3 Code, `t3_thread_read` gives `worktreePath` and `createdAt`; when `worktreePath` is null, the folder is the project root from `t3_project_read`).

Run [scripts/transcript.py](scripts/transcript.py) with `python3`:

- this thread: no arguments
- another thread: `--cwd <folder> --since <start time>`. When it warns about the start time, read the first lines of the dump and check they match the thread's first message.

It writes the record as plain text plus slices to a temp folder, and prints the counts and slice paths. Done when you have that output.

When it is this thread and the record is short (no compactions and under 20 messages from the user), everything is still in your context: skip to step 4 and write the brief yourself in the format from [merge.md](merge.md).

## 2. Read

Start one subagent per slice, all in one message. Each prompt holds three paths and nothing else: [reader.md](reader.md) in this skill's folder (its instructions, for it to read), its slice, and its notes file (`notes-NN.md` next to the slice). Wait for all of them. Done when every slice has a notes file.

## 3. Merge

Start one subagent whose prompt gives the path of [merge.md](merge.md) (its instructions, for it to read), the notes paths oldest first, the thread's working folder, and the brief path (`brief.md` in the dump folder). It checks the notes against the repo and returns the brief.

Leave reader.md and merge.md to the subagents: reading them here only fills this thread.

## 4. Brief

Delete the record from the dump folder, since it holds everything ever pasted into the chat: `rm -f <dump folder>/transcript.txt <dump folder>/slice-*.txt`. Keep `brief.md` and the notes.

Give the user the brief as your reply, in full: the rules list is the part most worth keeping. Add anything only you know, such as tasks started in this session that are still running. Close with the brief's path, so after the next compaction you can re-read it rather than lose the picture again.

When the thread is far too long (compacted twice or more, or more than 50 messages from the user), add one line saying so and that `handoff` would start a fresh thread. Say it once and move on.

This turn is read-only: end on the proposed next step and wait for the user.

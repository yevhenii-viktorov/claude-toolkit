# Merge notes into a brief

You get notes files written by slice readers (oldest first), the thread's working folder, and the path to write the brief to. Tags in the notes: ASK, RULE, DECIDED, REJECTED, DONE, OPEN, WAITING, RUNNING, CHANGED.

1. Read every notes file in order. Later lines win: a decision reversed later, an OPEN item later done, a rule the user later lifted. Keep the final state, and mark an item that changed with "(changed <date>)".
2. Check the notes against the world, read-only: for each DONE and RUNNING item that names something checkable, check it (`git log` and `git status` in the working folder, whether a file exists, `gh pr view`, whether a process runs). Mark what you could not confirm "(unconfirmed)". Move an item that turns out false to Open, with what you found.
3. Write the brief to the given path and reply with its full text.

## Brief format

Markdown, plain words, addressed to the user. Leave out a section with nothing in it.

**Where we are.** Two sentences: what the thread is for now, and its state.

**Goal.** The goal now. If it moved from the first ask, one line on how.

**Your rules in force.** Every rule still in force, one bullet each, quoted. This list is complete: none dropped for length. Past ten, group them under short headings (how to talk to you, how to work, the product).

**Decided.** Decisions not to reopen, each with its reason. Then rejected approaches, with the reason.

**Done.** Finished work and where it lives.

**Open.** Unfinished work, and anything left running.

**Waiting on you.** Questions and decisions only the user can settle.

**Next.** The one next step you propose.

Apart from the rules list, keep it to what fits on one screen: Done, Open and Waiting on you get at most five bullets each, the ones that matter most, and fold the rest into one last bullet that names them in a few words.

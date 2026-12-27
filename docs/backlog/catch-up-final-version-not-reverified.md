---
worth: yes
where: skills/catch-up/merge.md:29
added: 2026-12-20
---
# catch-up's last edits were never re-run

Two edits landed after the last test runs of commit 824803f's catch-up:

- `merge.md` caps Done, Open and Waiting on you at five bullets each. It was added because the last run on the longest test thread added 18.7k tokens to its context; the target is about 10k (two other runs added 9.0k and 10.2k).
- `reader.md`'s RULE examples were swapped for neutral ones, because the old ones mirrored the second test thread. That run kept 17 of the 22 standing rules in an answer key built from the user's own messages, plus 3 partly, so the result may have been flattered.

Re-run on both threads (their names and ids are in the project memory on the source Mac). Measure growth as the provider turn's `tokenUsage.usedTokens` before and after (T3's `statev2.sqlite`, table `orchestration_v2_projection_provider_turns`). Settled when the first lands near 10k and the second still keeps about 17 of 22.

Testing gotcha: a message sent into a thread by another agent (`t3_thread_send`) is marked as coming from an agent, and the receiving agent may skip a skill meant for the user. Send an honest test request, or run `claude -p --resume <copy> --fork-session` on a copy of the session cut before the test turns, and delete the copy afterwards.

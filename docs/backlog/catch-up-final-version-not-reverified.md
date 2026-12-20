---
worth: yes
where: skills/catch-up/merge.md:29
added: 2026-12-20
---
# catch-up's last edits were never re-run

Two edits landed after the last test runs of commit 824803f's catch-up:

- `merge.md` caps Done, Open and Waiting on you at five bullets each. It was added because the last run on the "SMTP Relay Prototype and Launch" T3 thread (2539cca8-da1f-4b6c-bd24-4c1621d19607) added 18.7k tokens to that thread's context; the target is about 10k (the paper trader and TrulyQR runs added 9.0k and 10.2k).
- `reader.md`'s RULE examples were swapped for neutral ones, because the old ones mirrored the "AI paper trader" thread (178bc6c8-90f0-44d1-a948-09293c0d9d03). That run kept 17 of the 22 standing rules in an answer key built from the user's own messages, plus 3 partly, so the result may have been flattered.

Re-run on both threads. Measure growth as the provider turn's `tokenUsage.usedTokens` before and after (T3's `statev2.sqlite`, table `orchestration_v2_projection_provider_turns`). Settled when SMTP lands near 10k and the paper trader still keeps about 17 of 22.

Testing gotcha: a message sent into a thread by another agent (`t3_thread_send`) is marked as coming from an agent, and the receiving agent may skip a skill meant for the user. Send an honest test request, or run `claude -p --resume <copy> --fork-session` on a copy of the session cut before the test turns, and delete the copy afterwards.

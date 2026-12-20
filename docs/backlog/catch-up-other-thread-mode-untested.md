---
worth: yes
where: skills/catch-up/SKILL.md:19
added: 2026-12-20
---
# catch-up on another thread never ran end to end

"Catch me up on <another thread>" looks up the thread's folder and start time, then runs `scripts/transcript.py --cwd <folder> --since <start time>`. A manual run found the right transcript for the TrulyQR thread, but only after a fix: a first message that was a skill command had been read as a notice. The delegated end-to-end test then reused the brief an earlier test had left in that thread instead of reading the transcript, so the readers and merge never ran in this mode.

Settled when a run on a thread with no earlier brief produces its brief from its own readers and merge.

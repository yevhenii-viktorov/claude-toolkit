---
worth: yes
where: skills/catch-up/SKILL.md:29
added: 2026-12-20
---
# catch-up leaves full transcript dumps on disk

`scripts/transcript.py` writes the whole conversation to `$TMPDIR/catch-up/<session id>/transcript.txt` plus `slice-*.txt`, and nothing deletes them. They include anything the user pasted in chat: the SMTP test thread's dump held a server root password pasted on 2026-11-18. Each catch-up leaves another copy until macOS clears the temp folder.

Fix: after the merge (step 3), delete `transcript.txt` and the slices; keep `brief.md`, which the reply points to for re-reading after compaction, and the notes. Settled when a run leaves only `brief.md` and `notes-*.md` in the dump folder.

---
worth: yes
added: 2026-12-28
---
# agents don't know about the yt-transcript command, and it isn't installed

`yt-transcript 'LINK'` prints a YouTube video's transcript with nothing installed for it: one shell file in
the root of the v-transcribe repo that asks the service on media-server, over SSH from other machines. It
went live on 2026-12-28 and works on the server, but no machine has it on its PATH and no rule mentions it,
so agents still install Python tools for transcripts. Deferred because it changes this repo's `CLAUDE.md` and
each machine's settings, and it was built in the v-transcribe thread. High priority: until this is done the
command helps nobody.

1. Mac and laptop: `scp media-server:/opt/v-transcribe/yt-transcript ~/.local/bin/`. If a machine has no
   `media-server` SSH entry, use the server's address from `SERVER.md` on that server.
   Server: `ln -s /opt/v-transcribe/yt-transcript ~/.local/bin/yt-transcript`.
   Make sure `~/.local/bin` is on PATH. Don't commit the script here: it contains the server's address.
2. Add to `CLAUDE.md`:

   ```
   - For a YouTube transcript run `yt-transcript 'LINK'`, always with the quotes. A video without subtitles can take longer than it lasts: run it in the background, or run it again to carry on waiting. If it fails, tell me its message. Never install Python or packages for this.
   ```
3. In each machine's `~/.claude/settings.json`, under `permissions`, add
   allow `"Bash(yt-transcript:*)"` and
   deny `"Bash(pip install:*)"`, `"Bash(pip3 install:*)"`, `"Bash(python3 -m pip:*)"`, `"Bash(uv pip:*)"`.
   First check that no skill needs the denied ones: product-video uses uv.

Settled when `yt-transcript 'https://www.youtube.com/watch?v=jNQXAC9IVRw'` prints a short text about
elephants on all three machines. SSH from the Mac and laptop was never tried with the command itself. In the
boxed T3 on those two it can't work: the box has no SSH key to the server, on purpose.

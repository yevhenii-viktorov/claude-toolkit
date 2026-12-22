---
worth: yes
where: README.md:96
added: 2026-12-22
---
# the source Mac never pulls this repo on its own

The other machines pull hourly, but the Mac where the repo is edited has no pull job (no crontab entry, no
LaunchAgent), because changes are meant to start there. Commit a367f4e reached GitHub on 2026-12-21 from another
checkout, and sessions on the Mac ran without that rule until a manual `git pull --rebase` on 2026-12-22.
Nothing warned about it. Medium priority: it costs a silently missing rule, no data.

Deferred because it needs a small decision: an hourly `git pull --ff-only && ./install.sh` on the Mac too (it can
refuse to run when the local branch has diverged or has conflicting uncommitted edits, so failures should be
visible), or a pull at the start of any edit to the repo. Settled when a commit pushed from another machine
shows up on the Mac without anyone pulling by hand.

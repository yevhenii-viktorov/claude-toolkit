---
worth: later
where: skills/product-video/scripts/printsign/main.go
added: 2026-12-23
---
# product-video can only print on a flat white panel

`printsign` finds the panel by its bright, grey-free edges, near where it was in the previous frame, and multiplies the artwork onto it. That covers signs. It cannot put a real app screen on a phone, or a label on a box or bottle: screens are not white paper, they move and tilt more, and packaging curves. So a video for an app product cannot show the real app yet.

A start could be a phone with a plain, evenly colored screen, tracked by that color and replaced rather than multiplied. Untested.

Worth settling when the first video that needs a phone screen or packaging comes up; until then nobody is affected.

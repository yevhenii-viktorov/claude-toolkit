---
worth: yes
where: skills/product-video/SKILL.md
added: 2026-12-23
---
# product-video has only remade the video it came from

The skill was tested by re-rendering its first video (a man hanging a sign, 768x512 rough, 1536x1024 full) from saved photos, prompt and seed. The output matched exactly, which proves the scripts and nothing about a new job. Never tried:

- a new video from the brief on, with new start and end photos
- a vertical size, for example a 512x768 rough
- color artwork in `scripts/printsign` (only a black and white sign was printed; the finger-shadow thresholds were tuned on that one clip)
- `scripts/setup.sh` on a machine without the model (it ran with the 35 GB already in place, so the download itself was skipped)

Settled when one new vertical video with color artwork goes through all seven steps, and `setup.sh` finishes from an empty `~/.local/share/product-video`. Fold what breaks back into the skill.

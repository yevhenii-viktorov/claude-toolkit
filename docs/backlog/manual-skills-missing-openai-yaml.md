---
worth: yes
added: 2026-12-22
---
# wtf and grill-me-old can be started by Codex on its own

Both set `disable-model-invocation: true`, which only Claude Code reads. The other manual-only skills also ship `agents/openai.yaml` so Codex treats them as manual too; these two don't, so Codex can pick them up unasked. Fix: copy the `agents/openai.yaml` shape from another manual skill (for example `skills/whats-next/agents/openai.yaml`). Priority: medium. Found comparing the toolkit with phuryn/product-engineering.

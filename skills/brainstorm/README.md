# brainstorm

Transform ambiguous ideas into executable plans through conversational discovery.

One question at a time, multiple choice preferred, with multi-angle analysis via lightweight lenses. Full pipeline: idea → BRIEF + ROADMAP + executable PLANs.

## When to use

- Brainstorming features
- Exploring requirements
- Validating designs
- Starting new projects

## Modes

- **Focused** — single feature or component (5–10 questions, produces a `PLAN`)
- **Comprehensive** — full project (15–25 questions, produces `BRIEF` + `ROADMAP` + `PLAN`s)

## Install

```bash
cp -r brainstorm ~/.claude/skills/
```

Then invoke with `/brainstorm` in Claude Code.

## Structure

```
brainstorm/
├── SKILL.md          # Entry point, principles, routing
├── workflows/        # Mode-specific workflows (focused, comprehensive, review, resume)
├── references/       # Lens system, plan templates, examples
└── templates/        # BRIEF, ROADMAP, PLAN scaffolds
```

## Credit

Based on two MIT-licensed skills: the plan templates and XML task format come from the `create-plans` skill in
[glittercowboy/taches-cc-resources](https://github.com/glittercowboy/taches-cc-resources) by Lex Christopherson
(its license is in [LICENSE](./LICENSE)), and the conversation style (one question at a time, multiple choice,
short summaries to confirm) follows the `brainstorming` skill in [obra/superpowers](https://github.com/obra/superpowers)
by Jesse Vincent. The lens system and the single idea-to-plan pipeline were added here.

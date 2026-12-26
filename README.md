# claude-toolkit

A collection of reusable resources for [Claude Code](https://docs.claude.com/en/docs/claude-code)
and Codex: behavioral guidelines and skills for building, reviewing, and shipping software.

## Contents

### Behavioral guidelines

[`CLAUDE.md`](./CLAUDE.md) — copy-paste-ready behavioral rules that reduce common LLM
coding mistakes (think before coding, simplicity, surgical changes, define done, plan/execute/report, writing style).
Drop into any project root, or merge into `~/.claude/CLAUDE.md` for global use.
Adapted from [forrestchang/andrej-karpathy-skills](https://github.com/forrestchang/andrej-karpathy-skills) (MIT):
the Tradeoff line and sections 1 to 3 follow it, sections 4 to 6 are reworked or new.

### Skills

| Skill | Description | Source |
|-------|-------------|--------|
| [brainstorm](./skills/brainstorm) | Transform ambiguous ideas into executable plans through conversational discovery. | based on [glittercowboy/taches-cc-resources](https://github.com/glittercowboy/taches-cc-resources) `create-plans` and [obra/superpowers](https://github.com/obra/superpowers) `brainstorming` |
| [grilling](./skills/grilling) | Stress-test a plan, decision, or idea a round of questions at a time. | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [grill-me](./skills/grill-me) | Manual shortcut that starts `grilling`. | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [grilling-old](./skills/grilling-old) | Earlier version of `grilling` that asks one question at a time. | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [grill-me-old](./skills/grill-me-old) | Manual shortcut that starts `grilling-old`. | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [grill-with-docs](./skills/grill-with-docs) | Grilling session that also writes the project's glossary and ADRs as you go (manual). | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [domain-modeling](./skills/domain-modeling) | Build and sharpen a project's domain model in `GLOSSARY.md` and ADRs. | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [loop-me](./skills/loop-me) | Grill yourself into workflow specs over several sessions (manual, beta). | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [handoff](./skills/handoff) | Compact the conversation into a handoff document for another agent (manual). | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [claude-handoff](./skills/claude-handoff) | Hand the conversation to a fresh background agent via `claude --bg` (manual, beta). | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [teach](./skills/teach) | Teach a skill or concept over several sessions, using the current folder as the workspace (manual). | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [to-questionnaire](./skills/to-questionnaire) | Turn a decision you can't answer alone into a questionnaire for someone who can (manual). | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [wait-what](./skills/wait-what) | Re-pitch the last message when it didn't land (manual). | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [wtf](./skills/wtf) | Stop and explain what's going on, with context (manual). | original |
| [humanizer](./skills/humanizer) | Make AI-sounding text read like a person wrote it; posts in your name follow your own voice. | [phuryn/product-engineering](https://github.com/phuryn/product-engineering) `work-humanizer`, modified |
| [fact-checker](./skills/fact-checker) | Check every factual claim in a draft or report against its original source. | original |
| [viral-recipe](./skills/viral-recipe) | Find what made your published posts work, from the numbers recorded in your post queue. | original |
| [writing-for-agents](./skills/writing-for-agents) | How to write skills, AGENTS.md/CLAUDE.md and other docs agents read. | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [writing-fragments](./skills/writing-fragments) | Grilling session that mines raw fragments for a future article (manual, beta). | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [writing-beats](./skills/writing-beats) | Shape an article as a journey of beats, one beat at a time (manual, beta). | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [writing-shape](./skills/writing-shape) | Shape raw material into an article paragraph by paragraph (manual, beta). | [mattpocock/skills](https://github.com/mattpocock/skills) |
| [backlog](./skills/backlog) | Keep a repo's deferred work in `docs/backlog/`, one file per item. | [umputun/cc-thingz](https://github.com/umputun/cc-thingz) |
| [whats-next](./skills/whats-next) | Write a handoff document for continuing in a fresh session (manual). | [glittercowboy/taches-cc-resources](https://github.com/glittercowboy/taches-cc-resources), modified |
| [wrap-up](./skills/wrap-up) | Close out a conversation: finish, capture or drop every loose end (manual). | original |
| [catch-up](./skills/catch-up) | Catch up on where a long thread stands, rebuilt from its full transcript rather than memory. | original |
| [solo-business-research](./skills/solo-business-research) | Solo-builder product research: worth building, 4-8 week MVP, first paying users. | own, built from public posts whose authors weren\'t recorded |
| [research-validated-saas-ideas](./skills/research-validated-saas-ideas) | Top 5 SaaS ideas in validated markets, each winning on one visible edge, buildable in two weeks. | own, built from public posts whose authors weren\'t recorded |
| [council](./skills/council) | Review council of user-chosen models (two providers by default), with a prompted single-provider fallback. | [t3dotgg/tstack](https://github.com/t3dotgg/tstack), modified |
| [sol-loop](./skills/sol-loop) | Review changes with GPT Sol in a loop before filing a PR. | [t3dotgg/tstack](https://github.com/t3dotgg/tstack) |
| [golang-code-review](./skills/golang-code-review) | Rigorous, idiomatic Go code review for diffs, PRs, and whole packages. | original |
| [java-code-review](./skills/java-code-review) | Rigorous Java code review for diffs, PRs, and whole packages, with optional house style. | original |
| [java-code-style](./skills/java-code-style) | Default Java house style for writing and reviewing code. | original |
| [full-send](./skills/full-send) | Prove, file, babysit, and merge a PR unattended. | [t3dotgg/tstack](https://github.com/t3dotgg/tstack) |
| [full-stop](./skills/full-stop) | Same as `full-send`, but stop with the PR ready to merge. | [t3dotgg/tstack](https://github.com/t3dotgg/tstack) |
| [file-pr](./skills/file-pr) | File a concise pull request. | [t3dotgg/tstack](https://github.com/t3dotgg/tstack) |
| [babysit-pr](./skills/babysit-pr) | Monitor a pull request through review and CI. | [t3dotgg/tstack](https://github.com/t3dotgg/tstack) |
| [leaving-pr-comments](./skills/leaving-pr-comments) | Format agent-authored GitHub PR comments. | [t3dotgg/tstack](https://github.com/t3dotgg/tstack) |
| [modernize](./skills/modernize) | Rebase and reassess an aging pull request. | [t3dotgg/tstack](https://github.com/t3dotgg/tstack) |
| [takeover](./skills/takeover) | Take over an existing PR, branch, or agent thread. | [t3dotgg/tstack](https://github.com/t3dotgg/tstack) |
| [debug-like-expert](./skills/debug-like-expert) | Methodical debugging: evidence, hypotheses, verification. | [glittercowboy/taches-cc-resources](https://github.com/glittercowboy/taches-cc-resources) |
| [product-video](./skills/product-video) | Make a short photorealistic product video on an Apple Silicon Mac, with your real sign or QR code printed on at the end. | original |
| [ui-ux-pro-max](./skills/ui-ux-pro-max) | UI/UX design intelligence: styles, palettes, font pairings, stacks. | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) |

Skills from other projects keep their original MIT license in their folder (`LICENSE`), and each of those folders
has a README that names its source.

## Credits

Most of this repo is other people's work, collected and in places changed:

- [Matt Pocock](https://github.com/mattpocock/skills): 16 skills, including the grilling, writing, handoff and teach ones.
- [Theo Browne](https://github.com/t3dotgg/tstack): 10 skills: the PR workflow ones, `sol-loop` and `council`.
- [Lex Christopherson](https://github.com/glittercowboy/taches-cc-resources): `debug-like-expert`, `whats-next` and the plan format in `brainstorm`.
- [Jesse Vincent](https://github.com/obra/superpowers): the conversation style in `brainstorm`.
- [Umputun](https://github.com/umputun/cc-thingz): `backlog`.
- [Next Level Builder](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill): `ui-ux-pro-max`.
- [Paweł Huryn](https://github.com/phuryn/product-engineering): the base of `humanizer`.
- [forrestchang/andrej-karpathy-skills](https://github.com/forrestchang/andrej-karpathy-skills): the base of `CLAUDE.md`.

## Installation

```bash
git clone https://github.com/yevhenii-viktorov/claude-toolkit.git
cd claude-toolkit
./install.sh
```

`install.sh` links every skill into `~/.claude/skills/` (Claude Code) and `~/.codex/skills/` (Codex).
It adds an `@<clone>/CLAUDE.md` import to the top of `~/.claude/CLAUDE.md`, so anything else in that file
stays as machine-specific notes, and links `~/.codex/AGENTS.md` to `CLAUDE.md` (Codex does not follow
imports). It only touches agents that are installed. Anything it replaces or rewrites is backed up first
(`~/.Trash` on macOS, `~/.local/share/claude-toolkit-backups` elsewhere).

The skills are links into the clone, so pulling updates them. Re-run the script after pulling to pick up
new skills:

```bash
git pull && ./install.sh
```

To pick and choose instead, copy single folders from `skills/` into `~/.claude/skills/` or `~/.codex/skills/`.

## License

[MIT](./LICENSE). Skills from other projects are MIT licensed by their authors; see the `LICENSE` file in each.

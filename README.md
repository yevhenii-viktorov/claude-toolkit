# claude-toolkit

My setup for [Claude Code](https://docs.claude.com/en/docs/claude-code) and Codex: a rules file and
skills for planning, reviewing, writing and shipping. Most of the skills are other people's work, and
they're [credited below](#credits).

## Before you install

### Some skills act without asking

These are made for handing work over and walking away, so they don't stop to check with you. Your agent's own
permission prompts still apply, unless you've turned them off.

| Skill | What it does on its own |
|-------|-------------------------|
| `full-send` | Commits, opens a pull request, force-pushes its branch after a rebase, and **merges it** once checks and reviews pass. It also skips "ask before testing" rules in your project. |
| `full-stop` | The same, except it leaves the merge to you. It starts when you write "full stop", **even if you only meant it as emphasis**. |
| `modernize` | Rebases an old pull request and force-pushes the branch. |
| `takeover` | Continues someone else's branch or pull request with `modernize`, `file-pr` and `babysit-pr`. |
| `file-pr` | Opens a real pull request, not a draft, and names the AI model in the description. |
| `babysit-pr` | Rebases the branch and pushes fixes for review findings and CI failures, replies to review comments from your account and resolves them. It merges only if you asked for that. |
| `council` | Sends the work to at least two models, applies the advice your agent agrees with and repeats, up to three rounds. **Every round is paid usage on each model.** |
| `sol-loop` | Up to three review rounds with GPT Sol, or five for things like security and data loss. That's paid usage too. |
| `golang-code-review`, `java-code-review` | When you point them at a pull request, they can check out its branch and run its build and tests. **That runs the author's code on your machine**, so be careful with strangers' pull requests. |
| `claude-handoff` | Starts a new Claude session in the background. |
| `catch-up` | Sends your whole conversation to subagents, one for each part of it. "Where are we?" is enough to start it. |
| `brainstorm` | Commits the plan it wrote to your current branch. |
| `ui-ux-pro-max` | Tells the agent to install Python if you don't have it. |
| `product-video` | Downloads a 35 GB video model the first time. |

`full-send`, `full-stop` and `modernize` force-push with `--force-with-lease`, so the push stops if somebody else pushed to the branch in the meantime.

If you don't want one of these, [copy only the skills you like](#picking-single-skills) instead of
running the installer.

### What you need

Git, macOS or Linux, and Claude Code or Codex. I haven't tried it on Windows. Most skills are only text and
need nothing else. These need more:

| Skill | Needs |
|-------|-------|
| `full-send`, `full-stop`, `file-pr`, `babysit-pr`, `modernize`, `takeover`, `leaving-pr-comments`, and `sol-loop` and the Go and Java reviews when you point them at a pull request | [`gh`](https://cli.github.com), signed in |
| `babysit-pr` | `python3`. By default it waits for a review from the Greptile or Macroscope bot, and `--until green` is for repos without one. |
| `council` | Models from two providers, for example Claude and GPT. With one provider it asks before running a weaker version. |
| `sol-loop`, `full-send`, `full-stop` | GPT Sol |
| `catch-up`, `ui-ux-pro-max` | `python3` |
| `humanizer` | `python3` for its optional check |
| `wrap-up` | `jq`, for conversations that were compacted |
| `viral-recipe` | `jq`, and a post queue your agent can read (I use my own, so this one probably won't work for you) |
| `product-video` | An Apple Silicon Mac (I've only tested 64 GB of memory), `uv`, `ffmpeg`, Go and Swift |

Several skills use [T3 Code](https://github.com/pingdotgg/t3code) tools when they're there and do without
them when they aren't.

## Installation

```bash
git clone https://github.com/yevhenii-viktorov/claude-toolkit.git
cd claude-toolkit
./install.sh
```

This links every skill into `~/.claude/skills/` (Claude Code) and `~/.codex/skills/` (Codex), for whichever
of the two you have. If you already have a skill with the same name, yours is moved to
`~/.local/share/claude-toolkit-backups/` and the script tells you. Your `CLAUDE.md` and `AGENTS.md` aren't
touched.

Keep the clone where it is, because the links point into it. To move it, uninstall first and install again
from the new place. Editing a linked skill edits the clone.

### Adding my rules too

```bash
./install.sh --with-rules
```

This makes every session follow [`CLAUDE.md`](./CLAUDE.md):

- **Claude Code**: a line importing the file goes at the top of your `~/.claude/CLAUDE.md`, and what you had
  stays below it.
- **Codex**: your `~/.codex/AGENTS.md` is **replaced** by a link to the file, because Codex doesn't follow
  imports. Yours goes to the backup folder, and Codex won't read it until you uninstall.

The script refuses if the path to the clone has a space in it, or if your `CLAUDE.md` is a link to an `AGENTS.md`.

Read the file before you do this. Sections 1 to 6 are for anybody, but section 7 and "T3 Code Threads" are how
I personally like to work: my Gmail for alerts, Go instead of Python, no em dashes. Copying sections 1 to 6
into your own `CLAUDE.md` is probably what you want.

### Updating

```bash
git pull && ./install.sh
```

The skills are links into the clone, so `git pull` alone already changes what your agent does. Run the script
again to pick up new skills and drop removed ones. If you added the rules, they stay added.

### Uninstalling

```bash
./install.sh --uninstall
```

This removes the links and the rules import, and puts back every skill and `AGENTS.md` it had moved away.
What you added to `~/.claude` and `~/.codex` since then stays. If you edited files in the clone, the script lists
them, so save those before you delete it. Run it from the same folder you installed from.

Installs from before this option existed kept replaced files in `~/.Trash` (macOS) or as
`claude-toolkit-replaced-*` in the backup folder. Those you have to move back by hand.

### Picking single skills

Copy the folders you want from `skills/` into `~/.claude/skills/` or `~/.codex/skills/`. Some skills call
others, so copy them together: `grill-me` needs `grilling`, `grill-with-docs` needs `grilling` and
`domain-modeling`, `full-stop` needs `full-send`, and `full-send` needs `sol-loop`, `file-pr`, `babysit-pr`
and `leaving-pr-comments`.

## Contents

### Behavioral guidelines

[`CLAUDE.md`](./CLAUDE.md) — copy-paste-ready behavioral rules that reduce common LLM
coding mistakes (think before coding, simplicity, surgical changes, define done, plan/execute/report, writing style).
Copy sections 1 to 6 into your own; the rest is how I work.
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
| [solo-business-research](./skills/solo-business-research) | Solo-builder product research: worth building, 4-8 week MVP, first paying users. | own, built from public posts whose authors weren't recorded |
| [research-validated-saas-ideas](./skills/research-validated-saas-ideas) | Top 5 SaaS ideas in validated markets, each winning on one visible edge, buildable in two weeks. | own, built from public posts whose authors weren't recorded |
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
- [Theo Browne](https://github.com/t3dotgg/tstack): 9 skills: the PR workflow ones, `sol-loop` and `council`.
- [Lex Christopherson](https://github.com/glittercowboy/taches-cc-resources): `debug-like-expert`, `whats-next` and the plan format in `brainstorm`.
- [Jesse Vincent](https://github.com/obra/superpowers): the conversation style in `brainstorm`.
- [Umputun](https://github.com/umputun/cc-thingz): `backlog`.
- [Next Level Builder](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill): `ui-ux-pro-max`.
- [Paweł Huryn](https://github.com/phuryn/product-engineering): the base of `humanizer`.
- [forrestchang/andrej-karpathy-skills](https://github.com/forrestchang/andrej-karpathy-skills): the base of `CLAUDE.md`.

## License

[MIT](./LICENSE). Skills from other projects are MIT licensed by their authors; see the `LICENSE` file in each.

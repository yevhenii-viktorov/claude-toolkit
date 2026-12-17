---
name: council
description: Trigger this if the user says 'council', including 'council plus <model>' or 'council with <models>'.
---

# Council

Before an audit, address outstanding PR comments, fix known issues, and run
relevant checks. Give council the updated implementation; do not defer known
fixes until reviews return. If the user wants to discard the implementation
and explore new ideas, skip fixes to code being replaced.

Bring in delegates to help with the user's request, usually for review or
feedback, each at high reasoning effort.

## Members

The user's request sets the members:

- No names (`council`): the default pair, the flagship of each of two
  providers, for example Claude Opus and GPT Sol.
- `council plus X` or `council+X`: the default pair plus X.
- Names without "plus" (`council opus fable`, `council with opus and
  gemini`): exactly those members.

Resolve each name against the models the harness lists:

- A family name (Opus, Sol, Fable, Astra): the highest version of that family.
- A version or model ID (`opus 5`, `gpt-6.1-sol`): exactly that model.
- A provider name alone: its flagship, Claude Opus for Claude and GPT Sol for
  GPT. Premium tiers such as Claude Fable and GPT Astra join only when named.
  For any other provider, its largest model that starts; if that one fails to
  start, take the next largest and say so.

Before starting, state the resolved model IDs in one line, for example
`Council: claude-opus-5-5, gpt-6.2-sol, claude-fable-5-2`.

In T3 Code, use `orchestrator_capabilities` to resolve the models, then
`delegate_task` to start one delegate per model in parallel. Elsewhere, use
the harness's subagent tools. If a member named by family, version or ID is
unavailable, report it instead of substituting. If the default pair cannot
reach two providers, say so and ask the user whether to run a single-provider
council instead. Never fall back without a yes. If the user named members from
one provider only, run them as named.

## Running the council

Give each delegate the request and relevant context. For review or feedback,
keep their work read-only. Collect their responses and summarize the useful
findings, disagreements, and recommended next steps.

For a code review, ask each delegate for a score out of 10.
Count each full review pass as one round.
A fresh review after fixes starts a new round.

If the work ends in a pull request, put the results in the PR description.
Put this section before the model and harness line at the end, with one row
per delegate:

```markdown
## Council review

Rounds: 2

| Delegate | Round 1 | Round 2 |
| --- | --- | --- |
| Claude Opus | 7/10 | 9/10 |
| GPT Sol | 8/10 | 10/10 |
```

If a delegate gives no score, write `no score`. Do not invent one.
If the PR is open, edit the description. Do not post a comment for this.
If there is no PR, put the same results in the final reply only.

If you agree with their recommendations, make the changes and request a fresh
review after. Stop after three rounds, or earlier when a round finds no
correctness, security or data-loss problem. List what is left and ask before
running more. A target score does not override this.

For visual design, show the user 3 to 5 rough directions first. Run a council
only on the one they pick, for usability and bugs, not taste.

Do not let repeated reviews result in scope creep. It is your job to fight to
keep scope limited.

## Single provider

This applies when the user agreed to the fallback, or named members from one
provider only.

- For the fallback, replace the default pair with two different models from
  the provider you can reach, strongest first, for example Claude Opus and
  Claude Sonnet. If it offers only one model, run two delegates of it. Members
  added with "plus" stay.
- Give each delegate a different lens on the same request: one hunting
  correctness bugs, one arguing for less code and tighter scope, and any
  further one checking that the result does what the user asked.
- Keep their contexts apart: no delegate sees another's review or your own
  conclusions.
- Models from one lab share blind spots. Treat their agreement as weaker
  evidence than a multi-provider council and say so in the summary.
- Label the results `## Council review (single provider)` and name each
  delegate with its lens, for example `Claude Opus (correctness)`.

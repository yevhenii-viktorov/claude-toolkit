# Workflow: Review Local Diff

<required_reading>
Always read first:
- the project's `AGENTS.md`/`CLAUDE.md`, plus `../java-code-style/SKILL.md` if the user opted in at intake (house style; wins over the references)
- references/checklist.md (master pre-flight list)

Read on-demand based on what's in the diff (the first three are this skill's primary focus — sanity-check them on every diff):
- references/idioms-style.md — always: naming, casing, `final`/`var`, control flow, `Optional` use
- references/code-smells.md — always: long methods, deep nesting, over-engineering, dead/duplicated code
- references/bugs-correctness.md — always: `==` vs `.equals`, nullability, `equals`/`hashCode`, overflow, autoboxing
- references/exceptions.md — if diff touches `try`/`catch`/`finally`, `Closeable`, or resource handling
- references/concurrency.md — if diff touches threads, `synchronized`, `volatile`, `Atomic*`, executors, shared state
- references/collections-streams.md — if diff touches `Stream`, `Collectors`, collections, `Optional` pipelines
- references/api-design.md — if diff changes a public/protected API surface, constructors, or class hierarchy
- references/security.md — if diff touches SQL, file paths, deserialization, crypto, auth, external input
- references/performance.md — if diff touches hot paths, loops, string building, regex, large collections
- references/testing.md — for `*Test.java` / `*Tests.java` / `*Spec` files
- references/modern-java.md — if a Java 21 construct (record, sealed, pattern match, switch expr, virtual thread) would clearly improve the diff
- references/structure.md — if diff adds/moves packages or introduces cross-package coupling
</required_reading>

<process>

## Step 1 — Identify what changed

Review everything this branch changes: its commits, staged and unstaged edits, and new files. If the user named a commit, range or branch, use that instead.

```bash
base=$(git merge-base HEAD "$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null || echo origin/main)" 2>/dev/null || git rev-parse HEAD)
git diff --stat "$base"  # file-level summary first
git diff "$base"         # branch commits + staged + unstaged, as one change
git status --porcelain -uall
```

`??` lines in the status are new files the diff doesn't show. Read each one in full. With no remote, the base falls back to `HEAD`, which covers only uncommitted work; say so in the review.

If the diff is empty and there are no new files, ask: "No local changes detected. Did you mean a specific commit, branch, or PR?"

## Step 2 — Understand intent

Read the surrounding code, not just the diff. The diff hides the lines on either side that decide whether a change is correct. For each changed file:
- Open the file with `Read` to see context around each hunk.
- Find call sites of changed methods/constructors (`grep` for the symbol) — a signature change or a newly-nullable return ripples outward.
- Note pre-existing issues — do **not** flag them. Only the diff. (A pre-existing bug directly worsened by the diff is fair game; say so explicitly.)

## Step 3 — Run static analysis

```bash
bash scripts/static-analysis.sh        # auto-detects Maven/Gradle, skips absent plugins
```

Prefer the project's own verify command when `AGENTS.md`/`CLAUDE.md`/the README or a Makefile names one (for example `mvn clean verify` with the `JAVA_HOME` it asks for), and report the SonarQube gate if the project uses it. The script is the fallback.

Capture output. **Don't restate** findings line-by-line — summarize ("Checkstyle clean; 2 SpotBugs `EI_EXPOSE_REP` on `OrderService`, fix those") and focus your review on what the tools can't see. If a tool isn't installed or the plugin isn't configured, note it once at the bottom — don't try to install tooling.

## Step 4 — Walk the diff with the checklist

Open references/checklist.md and scan the diff against each row, leading with the primary dimensions (house style, idioms, code smells, bugs). For every match:

1. Note `file:line`.
2. Capture the offending snippet (≤5 lines).
3. Identify the **rule** it violates and cite the source (`AGENTS.md: <section>`, `java-code-style: <section>`, Effective Java item, Google Java Style §, JLS §, SpotBugs/Checkstyle rule ID).
4. Write the fix as a code block — often the fix is *less code*.
5. Assign severity per the bar in SKILL.md.

Load additional reference files on demand for any dimension with hits.

## Step 5 — Write the review

Use templates/review-output.md. Order findings by severity (Critical → High → Medium → Nits). Within a severity, group by file.

**Self-check before delivering:**
- Did you flag anything outside the diff? (Drop it.)
- Did any finding duplicate the linter? (Drop or roll up under Static Analysis.)
- Does every Critical actually meet the Critical bar? (Demote if not.)
- Did you cite a rule for each finding? (If you can't, it's opinion — drop or demote.)
- Did you flag anything the house style allows (no `final` on parameters or classes, no Javadoc, layer packages, no builder)? (Drop it.)
- Did you check every changed line against the house style, including tests?
- Does the review's prose avoid em dashes?
- Did you check for over-engineering, not just bugs? (A simpler design is a valid finding.)
- Are there ≤3 positive observations and are they concrete? (Trim "good job overall" filler.)

## Step 6 — Deliver

Print the review in the chat. Do not write it to a file unless the user asked.

</process>

<success_criteria>
- Findings reference `file:line` from the diff.
- No pre-existing-code findings (unless the diff worsened them — flagged as such).
- Linter output summarized, not duplicated.
- Each finding has rule + fix.
- House style, smells, and bugs visibly led the review.
- Verdict line at the end (Approve / Approve with comments / Request changes).
</success_criteria>

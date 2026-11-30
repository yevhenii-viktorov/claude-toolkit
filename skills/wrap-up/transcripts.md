# Reading the transcript

For the wrap-up sweep of a compacted conversation: find this session's transcript, cut it at the last compaction, and extract the user and assistant text. Tool calls come out as one line each (`assistant [Bash] description`), enough to spot work that was started without carrying its output. Write the result to a file and read it in chunks when it is long.

## Claude Code

`~/.claude/projects/<cwd slug>/<session id>.jsonl`. Compaction appends a `compact_boundary` record and keeps every earlier line.

```sh
f=$(ls ~/.claude/projects/*/"$CLAUDE_CODE_SESSION_ID".jsonl)
n=$(grep -n '"subtype":"compact_boundary"' "$f" | tail -1 | cut -d: -f1)
if [ -n "$n" ]; then head -n "$n" "$f"; else cat "$f"; fi | jq -r '
  select((.type == "user" or .type == "assistant") and .isMeta != true and .isCompactSummary != true and .isSidechain != true)
  | .type as $who
  | (if (.message.content | type) == "string" then [{type: "text", text: .message.content}] else .message.content end)[]
  | if .type == "text" and (.text | startswith("<system-reminder>") | not) then "\($who): \(.text)"
    elif .type == "tool_use" then "\($who) [\(.name)] \(.input.description // (.input | tostring | .[0:150]))"
    else empty end'
```

Without `CLAUDE_CODE_SESSION_ID`, take the newest `.jsonl` in the folder named after the session's working directory, with `/` and `.` replaced by `-`.

## Codex

`~/.codex/sessions/YYYY/MM/DD/rollout-<timestamp>-<thread id>.jsonl`. How Codex records compaction is unverified: cut at the last `compacted` record if one exists, otherwise read the whole file.

```sh
f=$(ls ~/.codex/sessions/*/*/*/rollout-*-"$CODEX_THREAD_ID".jsonl)
n=$(grep -n '"type":"compacted"' "$f" | tail -1 | cut -d: -f1)
if [ -n "$n" ]; then head -n "$n" "$f"; else cat "$f"; fi | jq -r '
  select(.type == "response_item") | .payload
  | if .type == "message" and (.role == "user" or .role == "assistant") then
      .role as $who | .content[] | select(.text and (.text | test("^(<|# AGENTS\\.md)") | not)) | "\($who): \(.text)"
    elif .type == "custom_tool_call" or .type == "function_call" then
      "assistant [\(.name)] \((.input // .arguments // "") | .[0:150])"
    else empty end'
```

Without `CODEX_THREAD_ID`, take the newest rollout whose first line (`session_meta`) has this session's `cwd`.

## T3 Code

T3 Code runs Claude Code or Codex underneath, so use that section. If the thread switched provider, that file holds only part of the conversation: read the thread with `t3_thread_read` instead, `threadId` set to `$T3CODE_THREAD_ID`, `afterPosition: -1`, then page with `nextPosition` until `hasMore` is false.

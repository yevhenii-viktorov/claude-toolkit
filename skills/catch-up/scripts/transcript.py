#!/usr/bin/env python3
"""Dump a Claude Code or Codex transcript to plain text and cut it into slices.

Prints a short summary for the main thread; the text itself goes to files only.

  transcript.py                      this session (CLAUDE_CODE_SESSION_ID or CODEX_THREAD_ID)
  transcript.py FILE                 a given transcript file
  transcript.py --cwd DIR --since T  the transcript of another thread that ran in DIR and started at T (ISO time)
"""
import argparse
import datetime as dt
import glob
import json
import os
import re
import sys
import tempfile

HOME = os.path.expanduser("~")
USER_TEXT_CAP = 4000
NOTICE_CAP = 600
NOTICE_PREFIXES = ("<task-notification>", "Delegated task ", "<local-command")


def parse_ts(s):
    if not s:
        return None
    try:
        return dt.datetime.fromisoformat(s.replace("Z", "+00:00"))
    except ValueError:
        return None


def cap(text, n):
    return text if len(text) <= n else text[:n] + f" [... {len(text) - n} more chars cut]"


def clean_user_text(text):
    text = re.sub(r"<system-reminder>.*?</system-reminder>", "", text, flags=re.S).strip()
    command = re.search(r"<command-name>(.*?)</command-name>", text, re.S)
    if command:
        args = re.search(r"<command-args>(.*?)</command-args>", text, re.S)
        return f"{command.group(1).strip()} {args.group(1).strip() if args else ''}".strip()
    if "<assistant_citations>" in text:
        head, _, rest = text.partition("<assistant_citations>")
        quotes = re.findall(r'"text":\s*"((?:[^"\\]|\\.){0,200})', rest)
        comments = re.findall(r'"comment":\s*"((?:[^"\\]|\\.)*)"', rest)
        parts = [head.strip()]
        parts += [f'(quoting you: "{q}...")' for q in quotes]
        parts += [f"(comment on the quote: {c})" for c in comments]
        text = "\n".join(p for p in parts if p)
    return text


def tool_line(name, inp):
    if isinstance(inp, dict):
        desc = inp.get("description") or inp.get("prompt") or inp.get("command") or json.dumps(inp, ensure_ascii=False)
    else:
        desc = str(inp)
    return f"  [{name}] {' '.join(str(desc).split())[:150]}"


def claude_entries(path):
    for line in open(path, encoding="utf-8", errors="replace"):
        try:
            r = json.loads(line)
        except json.JSONDecodeError:
            continue
        ts = parse_ts(r.get("timestamp"))
        if r.get("type") == "system" and r.get("subtype") == "compact_boundary":
            trig = (r.get("compactMetadata") or {}).get("trigger", "")
            yield ts, "compaction", trig
            continue
        if r.get("type") not in ("user", "assistant") or r.get("isMeta") or r.get("isSidechain") or r.get("isCompactSummary"):
            continue
        content = (r.get("message") or {}).get("content")
        if isinstance(content, str):
            content = [{"type": "text", "text": content}]
        if not isinstance(content, list):
            continue
        if r["type"] == "user":
            texts = [c.get("text", "") for c in content if c.get("type") == "text"]
            if not texts:
                continue
            text = "\n".join(texts).strip()
            if not text:
                continue
            if not text.startswith(NOTICE_PREFIXES):
                text = clean_user_text(text)
            if text.startswith(NOTICE_PREFIXES) or re.fullmatch(r"/\S+", text):
                yield ts, "notice", cap(" ".join(text.split()), NOTICE_CAP)
            elif text:
                yield ts, "you", cap(text, USER_TEXT_CAP)
        else:
            for c in content:
                if c.get("type") == "text" and c.get("text", "").strip():
                    yield ts, "me", c["text"].strip()
                elif c.get("type") == "tool_use":
                    yield ts, "tool", tool_line(c.get("name"), c.get("input"))


def codex_entries(path):
    for line in open(path, encoding="utf-8", errors="replace"):
        try:
            r = json.loads(line)
        except json.JSONDecodeError:
            continue
        ts = parse_ts(r.get("timestamp"))
        p = r.get("payload") or {}
        if "compact" in r.get("type", "") or "compact" in str(p.get("type", "")):
            yield ts, "compaction", ""
            continue
        if r.get("type") != "response_item":
            continue
        if p.get("type") == "message" and p.get("role") in ("user", "assistant"):
            text = "\n".join(c.get("text", "") for c in p.get("content", []) if c.get("text")).strip()
            if not text or text.startswith(("<environment_context", "<user_instructions", "# AGENTS.md")):
                continue
            if p["role"] == "user":
                yield ts, "you", cap(clean_user_text(text), USER_TEXT_CAP)
            else:
                yield ts, "me", text
        elif p.get("type") in ("function_call", "custom_tool_call"):
            yield ts, "tool", tool_line(p.get("name"), p.get("input") or p.get("arguments") or "")


def is_codex(path):
    with open(path, encoding="utf-8", errors="replace") as f:
        first = f.readline()
    return '"session_meta"' in first


def first_time(path):
    entries = codex_entries(path) if is_codex(path) else claude_entries(path)
    return next((ts for ts, _, _ in entries if ts), None)


def find_current():
    sid = os.environ.get("CLAUDE_CODE_SESSION_ID")
    if sid:
        hits = glob.glob(f"{HOME}/.claude/projects/*/{sid}.jsonl")
        if hits:
            return hits[0]
    tid = os.environ.get("CODEX_THREAD_ID")
    if tid:
        hits = glob.glob(f"{HOME}/.codex/sessions/*/*/*/rollout-*-{tid}.jsonl")
        if hits:
            return hits[0]
    sys.exit("No transcript for this session: CLAUDE_CODE_SESSION_ID and CODEX_THREAD_ID are both unset or point nowhere. Pass the file.")


def find_other(cwd, since):
    cwd = os.path.realpath(cwd) if os.path.exists(cwd) else cwd
    slugs = {re.sub(r"[^A-Za-z0-9]", "-", c) for c in (cwd, os.path.abspath(cwd))}
    candidates = [f for s in slugs for f in glob.glob(f"{HOME}/.claude/projects/{s}/*.jsonl")]
    for f in glob.glob(f"{HOME}/.codex/sessions/*/*/*/rollout-*.jsonl"):
        try:
            with open(f, encoding="utf-8") as fh:
                meta = json.loads(fh.readline()).get("payload", {})
        except (json.JSONDecodeError, OSError):
            continue
        if meta.get("cwd") in (cwd, os.path.abspath(cwd)):
            candidates.append(f)
    start = parse_ts(since)
    best = None
    for f in candidates:
        t = first_time(f)
        if not t or t < start - dt.timedelta(minutes=10):
            continue
        gap = abs((t - start).total_seconds())
        if best is None or gap < best[0]:
            best = (gap, f)
    if not best:
        sys.exit(f"No transcript found for a thread in {cwd} started at {since}. Read the thread with the host's thread tools instead.")
    if best[0] > 600:
        print(f"warning: closest transcript started {best[0] / 60:.0f} min away from the thread; check the first message matches")
    return best[1]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("file", nargs="?")
    ap.add_argument("--cwd")
    ap.add_argument("--since")
    ap.add_argument("--out")
    ap.add_argument("--slice-chars", type=int, default=200_000)
    a = ap.parse_args()

    if a.file:
        path = a.file
    elif a.cwd and a.since:
        path = find_other(a.cwd, a.since)
    else:
        path = find_current()
    sid = os.path.splitext(os.path.basename(path))[0][-36:]
    out = a.out or os.path.join(os.environ.get("TMPDIR") or tempfile.gettempdir(), "catch-up", sid)
    os.makedirs(out, mode=0o700, exist_ok=True)
    for old in glob.glob(os.path.join(out, "slice-*.txt")):
        os.remove(old)

    entries = list(codex_entries(path) if is_codex(path) else claude_entries(path))
    blocks, you_times, notices, compactions = [], [], 0, 0
    for ts, kind, text in entries:
        stamp = ts.astimezone().strftime("%Y-%m-%d %H:%M") if ts else "?"
        if kind == "compaction":
            compactions += 1
            blocks.append((ts, False, f"\n=== compaction {compactions} {text} {stamp} ===\n"))
        elif kind == "tool":
            blocks.append((ts, False, text + "\n"))
        else:
            if kind == "you":
                you_times.append(ts)
            if kind == "notice":
                notices += 1
            blocks.append((ts, kind == "you", f"\n--- {stamp} {kind}\n{text}\n"))

    full = "".join(b[2] for b in blocks)
    with open(os.path.join(out, "transcript.txt"), "w", encoding="utf-8") as f:
        f.write(full)

    slices, cur, size = [], [], 0
    for b in blocks:
        if cur and size >= a.slice_chars and (b[1] or size >= a.slice_chars * 1.5):
            slices.append(cur)
            cur, size = [], 0
        cur.append(b)
        size += len(b[2])
    if cur and slices and sum(len(b[2]) for b in cur) < a.slice_chars // 4:
        slices[-1] += cur
    elif cur:
        slices.append(cur)

    print(f"transcript: {path}")
    times = [t for t in you_times if t]
    days = len({t.astimezone().date() for t in times})
    print(f"your messages: {len(you_times)} (plus {notices} notices from tasks and commands)")
    print(f"compactions: {compactions}")
    if times:
        print(f"span: {times[0].astimezone():%Y-%m-%d} to {times[-1].astimezone():%Y-%m-%d}, active on {days} days")
        if len(times) > 1:
            print(f"gap before your latest message: {(times[-1] - times[-2]).total_seconds() / 3600:.1f} h")
    print(f"dump: {out}/transcript.txt ({len(full) // 1000}k chars)")
    print(f"slices: {len(slices)}")
    for i, s in enumerate(slices, 1):
        name = os.path.join(out, f"slice-{i:02d}.txt")
        with open(name, "w", encoding="utf-8") as f:
            f.write("".join(b[2] for b in s))
        ts = [b[0] for b in s if b[0]]
        rng = f"{ts[0].astimezone():%Y-%m-%d %H:%M} to {ts[-1].astimezone():%Y-%m-%d %H:%M}" if ts else "?"
        print(f"  {name}  {rng}  {sum(len(b[2]) for b in s) // 1000}k chars")


if __name__ == "__main__":
    main()

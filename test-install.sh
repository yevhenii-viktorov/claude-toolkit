#!/bin/sh
# Runs install.sh the way a stranger would, always with a throwaway HOME.
set -u

src=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
unset CLAUDE_CONFIG_DIR CODEX_HOME
failed=0

mkdir -p "$tmp/clone/skills"
cp "$src/CLAUDE.md" "$src/install.sh" "$tmp/clone/"
for s in "$src"/skills/*/; do
  mkdir "$tmp/clone/skills/$(basename "$s")"
  cp "$s/SKILL.md" "$tmp/clone/skills/$(basename "$s")/"
done

ok() { echo "ok   $case: $1"; }
bad() { echo "FAIL $case: $1"; failed=1; }
check() { what=$1; shift; if "$@"; then ok "$what"; else bad "$what"; fi; }
same() { if [ "$2" = "$3" ]; then ok "$1"; else bad "$1"; printf '%s\n' "$2" > "$tmp/a"; printf '%s\n' "$3" > "$tmp/b"; diff "$tmp/a" "$tmp/b" | head -20; fi; }
missing() { [ ! -e "$1" ] && [ ! -L "$1" ]; }

start() {
  case=$1
  HOME=$tmp/$(echo "$case" | tr ' ' -)
  export HOME
  repo=$HOME/code/claude-toolkit
  data=$HOME/.local/share/claude-toolkit-backups
  mkdir -p "$HOME/code"
  cp -R "$tmp/clone" "$repo"
}

# Everything in the agents' folders: names, types, permissions, link targets, contents.
snap() {
  (
    cd "$HOME" || exit
    find . \( -path ./code -o -path ./.local \) -prune -o -exec ls -ldn {} + |
      awk '{ m = substr($0, 1, 10); for (i = 0; i < 8; i++) sub(/^[^ ]+ +/, ""); print m, $0 }' | sort
    find . \( -path ./code -o -path ./.local \) -prune -o -type f -exec cksum {} + | sort
  )
}

run() { "$repo/install.sh" "$@" > "$tmp/out" 2>&1; }
roundtrip() {
  before=$(snap)
  check "install exits 0" run "$@"
  once=$(snap)
  check "second install exits 0" run
  same "second install changes nothing" "$once" "$(snap)"
  check "uninstall exits 0" run --uninstall
  same "uninstall puts everything back" "$before" "$(snap)"
  check "uninstall leaves no backup behind" missing "$data"
}

lived_in() {
  mkdir -p "$HOME/.claude/skills/council" "$HOME/.claude/skills/my own skill" "$HOME/.codex/skills/.system" "$HOME/dotfiles/wtf"
  echo mine > "$HOME/.claude/skills/council/SKILL.md"
  echo mine > "$HOME/.claude/skills/my own skill/SKILL.md"
  echo mine > "$HOME/dotfiles/wtf/SKILL.md"
  ln -s ../../dotfiles/wtf "$HOME/.codex/skills/wtf"
  printf '# My rules\n\nno newline at the end' > "$HOME/.claude/CLAUDE.md"
  chmod 600 "$HOME/.claude/CLAUDE.md"
  echo '# My Codex rules' > "$HOME/.codex/AGENTS.md"
}

start "no agents"
check "says so and fails" sh -c '! "$0" > /dev/null 2>&1' "$repo/install.sh"
same "creates nothing" "$(find "$HOME" -path "$repo" -prune -o -print | sort)" "$HOME
$HOME/code"

for flag in "" --with-rules; do
  start "empty claude $flag"
  mkdir "$HOME/.claude"
  roundtrip $flag

  start "empty codex $flag"
  mkdir "$HOME/.codex"
  roundtrip $flag

  start "empty skills folders $flag"
  mkdir -p "$HOME/.claude/skills" "$HOME/.codex/skills"
  : > "$HOME/.claude/CLAUDE.md"
  roundtrip $flag

  start "lived in $flag"
  lived_in
  roundtrip $flag

  start "dotfiles links $flag"
  mkdir -p "$HOME/dotfiles/skills" "$HOME/.claude" "$HOME/.codex"
  echo '# My rules' > "$HOME/dotfiles/CLAUDE.md"
  ln -s "$HOME/dotfiles/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
  ln -s "$HOME/dotfiles/CLAUDE.md" "$HOME/.codex/AGENTS.md"
  ln -s "$HOME/dotfiles/skills" "$HOME/.claude/skills"
  ln -s "$HOME/dotfiles/skills" "$HOME/.codex/skills"
  roundtrip $flag
done

start "rules are opt-in"
lived_in
rules=$(cat "$HOME/.claude/CLAUDE.md" "$HOME/.codex/AGENTS.md")
run
same "plain install leaves both rules files alone" "$rules" "$(cat "$HOME/.claude/CLAUDE.md" "$HOME/.codex/AGENTS.md")"
check "skills are linked" [ "$(readlink "$HOME/.claude/skills/wrap-up")" = "$repo/skills/wrap-up" ]
check "own skill is kept" [ -f "$HOME/.claude/skills/my own skill/SKILL.md" ]
run --with-rules
check "import is the first line" [ "$(head -1 "$HOME/.claude/CLAUDE.md")" = "@$repo/CLAUDE.md" ]
check "own rules stay below it" grep -q 'no newline at the end' "$HOME/.claude/CLAUDE.md"
check "AGENTS.md is linked" [ "$(readlink "$HOME/.codex/AGENTS.md")" = "$repo/CLAUDE.md" ]

start "machine that already has the rules"
mkdir -p "$HOME/.claude/skills" "$HOME/.codex/skills"
for s in "$repo"/skills/*/; do
  ln -s "$repo/skills/$(basename "$s")" "$HOME/.claude/skills/"
  ln -s "$repo/skills/$(basename "$s")" "$HOME/.codex/skills/"
done
printf '@%s/CLAUDE.md\n\n# This machine\n' "$repo" > "$HOME/.claude/CLAUDE.md"
ln -s "$repo/CLAUDE.md" "$HOME/.codex/AGENTS.md"
before=$(snap)
run
same "plain run changes nothing" "$before" "$(snap)"
same "plain run prints nothing" "" "$(cat "$tmp/out")"
rm "$HOME/.codex/AGENTS.md"
run
check "a lost AGENTS.md link comes back" [ "$(readlink "$HOME/.codex/AGENTS.md")" = "$repo/CLAUDE.md" ]

start "update"
lived_in
before=$(snap)
run
mkdir "$repo/skills/brand-new"
rm -r "$repo/skills/council"
run
check "new skill is linked" [ -L "$HOME/.claude/skills/brand-new" ]
same "own skill returns when the repo drops its namesake" mine "$(cat "$HOME/.claude/skills/council/SKILL.md")"
run --uninstall
same "uninstall puts everything back" "$before" "$(snap)"

start "own AGENTS.md, rules imported by hand"
lived_in
printf '@%s/CLAUDE.md\n' "$repo" > "$HOME/.claude/CLAUDE.md"
run
same "plain install leaves AGENTS.md alone" "# My Codex rules" "$(cat "$HOME/.codex/AGENTS.md")"

start "CLAUDE.md is a link to AGENTS.md"
lived_in
rm "$HOME/.claude/CLAUDE.md"
ln -s ../.codex/AGENTS.md "$HOME/.claude/CLAUDE.md"
before=$(snap)
check "rules are refused" sh -c '! "$0" --with-rules > /dev/null 2>&1' "$repo/install.sh"
same "changes nothing" "$before" "$(snap)"

start "space in the clone path"
lived_in
mkdir "$HOME/code/my projects"
mv "$repo" "$HOME/code/my projects/"
repo="$HOME/code/my projects/claude-toolkit"
check "rules are refused" sh -c '! "$0" --with-rules > /dev/null 2>&1' "$repo/install.sh"
roundtrip

start "uninstall from another folder"
lived_in
run
cp -R "$repo" "$HOME/code/other"
check "says so and fails" sh -c '! "$0" --uninstall > /dev/null 2>&1' "$HOME/code/other/install.sh"

start "link deleted by hand"
lived_in
before=$(snap)
run
rm "$HOME/.claude/skills/council"
run --uninstall
same "uninstall puts everything back" "$before" "$(snap)"

start "clone edited through a link"
lived_in
git -C "$repo" init -q
git -C "$repo" add .
git -C "$repo" -c user.name=t -c user.email=t commit -qm t
run --with-rules
echo "learned today" >> "$HOME/.codex/AGENTS.md"
run --uninstall
check "uninstall warns before the clone is deleted" grep -q "CLAUDE.md" "$tmp/out"
check "and does not say to delete it" sh -c '! grep -q "You can delete" "$0"' "$tmp/out"

start "odd bytes in CLAUDE.md"
mkdir "$HOME/.claude"
printf 'old\n' > "$HOME/.claude/CLAUDE.md"
run --with-rules
{ echo first; cat "$HOME/.claude/CLAUDE.md"; printf 'caf\351 \000 end'; } > "$tmp/new"
cat "$tmp/new" > "$HOME/.claude/CLAUDE.md"
run --uninstall
same "only the import line goes" "$(printf 'first\n\nold\ncaf\351 \000 end' | cksum)" "$(cksum < "$HOME/.claude/CLAUDE.md")"

start "edits after install"
lived_in
run --with-rules
echo ' plus a later line' >> "$HOME/.claude/CLAUDE.md"
rm "$HOME/.claude/skills/wtf"
mkdir "$HOME/.claude/skills/wtf"
run --uninstall
same "later edits to CLAUDE.md survive" "# My rules

no newline at the end plus a later line" "$(cat "$HOME/.claude/CLAUDE.md")"
check "a skill put in place of a link survives" [ -d "$HOME/.claude/skills/wtf" ]

start "clone moved"
lived_in
before=$(snap)
run
mv "$repo" "$HOME/code/elsewhere"
repo=$HOME/code/elsewhere
run
check "links point at the new place" [ "$(readlink "$HOME/.claude/skills/council")" = "$repo/skills/council" ]
run --uninstall
same "uninstall puts everything back" "$before" "$(snap)"

start "bad option"
mkdir "$HOME/.claude"
before=$(snap)
check "is refused" sh -c '! "$0" --with-rulez > /dev/null 2>&1' "$repo/install.sh"
same "changes nothing" "$before" "$(snap)"

[ "$failed" = 0 ] && echo "all passed"
exit "$failed"

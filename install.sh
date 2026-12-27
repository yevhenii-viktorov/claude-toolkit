#!/bin/sh
# Link this repo's skills into Claude Code and Codex, or take them out again.
# Safe to re-run: correct links are kept, anything else in the way is moved to a backup folder.
set -eu

usage() {
  cat <<'USAGE'
usage: ./install.sh                link the skills; your CLAUDE.md and AGENTS.md stay as they are
       ./install.sh --with-rules   also import this repo's CLAUDE.md into yours and replace Codex's AGENTS.md with it
       ./install.sh --uninstall    remove all of it and put back what was there before
USAGE
}

mode=${1-}
case $mode in
  '' | --with-rules | --uninstall) ;;
  -h | --help) usage; exit 0 ;;
  *) usage >&2; exit 2 ;;
esac

repo=$(cd "$(dirname "$0")" && pwd)
rules=$repo/CLAUDE.md
data=$HOME/.local/share/claude-toolkit-backups
backup=$data/$(date +%Y%m%d-%H%M%S)-$$
claude_home=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
codex_home=${CODEX_HOME:-$HOME/.codex}

points_to() { [ -L "$1" ] && [ "$(readlink "$1")" = "$2" ]; }
has_import() { [ -f "$1" ] && grep -qxF "@$rules" "$1"; }

note_created() {
  mkdir -p "$data"
  printf '%s\n' "$1" >> "$data/created"
}
was_created() { [ -f "$data/created" ] && grep -qxF "$1" "$data/created"; }

link() {
  if points_to "$2" "$1"; then
    return 0
  fi
  if [ -e "$2" ] || [ -L "$2" ]; then
    mkdir -p "$backup${2%/*}"
    mv "$2" "$backup$2"
    echo "moved your $2 to $backup$2"
  fi
  ln -s "$1" "$2"
  echo "linked $2"
}

# Put back the newest thing that was moved away from $1, unless something is there now. An
# absolute link that leads nowhere is skipped: it is what a moved clone leaves behind.
restore() {
  if [ -e "$1" ] || [ -L "$1" ]; then
    return 0
  fi
  found=
  for old in "$data"/*; do
    if [ -L "$old$1" ] && [ ! -e "$old$1" ]; then
      case $(readlink "$old$1") in /*) continue ;; esac
    fi
    if [ -e "$old$1" ] || [ -L "$old$1" ]; then
      found=$old$1
    fi
  done
  if [ -n "$found" ]; then
    mv "$found" "$1"
    echo "put back your $1"
  fi
}

unlink_ours() {
  rm "$1"
  echo "removed $1"
  removed=1
}

install_skills() {
  if [ ! -d "$1/skills" ]; then
    mkdir "$1/skills"
    note_created "$1/skills"
  fi
  for skill in "$repo"/skills/*/; do
    skill=${skill%/}
    link "$skill" "$1/skills/${skill##*/}"
  done
  for entry in "$1"/skills/*; do
    if [ -L "$entry" ] && [ ! -e "$entry" ]; then
      case $(readlink "$entry") in
        "$repo"/*) unlink_ours "$entry"; restore "$entry" ;;
      esac
    fi
  done
}

uninstall_skills() {
  for entry in "$1"/skills/*; do
    if [ -L "$entry" ]; then
      case $(readlink "$entry") in
        "$repo"/*) unlink_ours "$entry" ;;
      esac
    fi
  done
  for old in "$data"/*"$1"/skills/*; do
    if [ -e "$old" ] || [ -L "$old" ]; then
      restore "$1/skills/${old##*/}"
    fi
  done
  if was_created "$1/skills"; then
    rmdir "$1/skills" 2>/dev/null || echo "kept $1/skills, it has skills of yours"
  fi
}

# Claude Code follows @imports, so each machine keeps its own CLAUDE.md for
# machine-specific notes and imports the shared rules from this repo.
# Writing into the file instead of replacing it keeps its permissions, and its link if it is one.
add_import() {
  if points_to "$1" "$rules"; then
    rm "$1"
  fi
  if has_import "$1"; then
    return 0
  fi
  if [ -f "$1" ]; then
    mkdir -p "$backup${1%/*}"
    cp -p "$1" "$backup$1"
    { printf '@%s\n\n' "$rules"; cat "$backup$1"; } > "$1"
  elif [ -L "$1" ]; then
    echo "skipped $1: it is a link that leads nowhere" >&2
    return 0
  else
    printf '@%s\n' "$rules" > "$1"
    note_created "$1"
  fi
  echo "added the rules import to $1"
}

remove_import() {
  if ! has_import "$1"; then
    return 0
  fi
  # head and tail, unlike grep and sed, leave every other byte as it is
  at=$(IMPORT="@$rules" LC_ALL=C awk '$0 == ENVIRON["IMPORT"] { print NR; exit }' "$1")
  after=$((at + 1))
  if [ "$at" = 1 ] && [ -z "$(sed -n 2p "$1")" ]; then
    after=3
  fi
  rest=$(mktemp)
  if [ "$at" -gt 1 ]; then
    head -n "$((at - 1))" "$1" > "$rest"
  fi
  tail -n "+$after" "$1" >> "$rest"
  cat "$rest" > "$1"
  rm "$rest"
  echo "removed the rules import from $1"
  removed=1
  for old in "$data"/*; do
    if cmp -s "$old$1" "$1"; then
      rm "$old$1"
    fi
  done
  if [ ! -s "$1" ] && was_created "$1"; then
    rm "$1"
  fi
}

if [ ! -d "$claude_home" ] && [ ! -d "$codex_home" ]; then
  echo "Neither $claude_home nor $codex_home exists. Start Claude Code or Codex once, then run this again." >&2
  exit 1
fi

if [ "$mode" = --uninstall ]; then
  removed=
  for home in "$claude_home" "$codex_home"; do
    uninstall_skills "$home"
  done
  remove_import "$claude_home/CLAUDE.md"
  if points_to "$codex_home/AGENTS.md" "$rules"; then
    unlink_ours "$codex_home/AGENTS.md"
  fi
  if [ -d "$codex_home" ]; then
    restore "$codex_home/AGENTS.md"
  fi
  if [ -z "$removed" ]; then
    echo "Nothing here points to $repo. If you installed from another folder, run --uninstall there." >&2
    exit 1
  fi
  if [ -d "$data" ]; then
    rm -f "$data/created"
    find "$data" -depth -type d -exec rmdir {} \; 2>/dev/null || true
  fi
  if [ -d "$data" ]; then
    echo "Some older copies of your files are still in $data."
  fi
  changes=$(git -C "$repo" status --short 2>/dev/null || true)
  if [ -n "$changes" ]; then
    echo "Uninstalled. Before you delete $repo, save these changes made in it, some may be yours:"
    echo "$changes"
  else
    echo "Uninstalled. You can delete $repo now."
  fi
  exit 0
fi

if [ "$mode" = --with-rules ]; then
  case $repo in
    *[[:space:]]*)
      echo "Claude Code cannot import from a path with a space in it. Move $repo and try again." >&2
      exit 1
      ;;
  esac
  if [ -L "$claude_home/CLAUDE.md" ]; then
    case $(readlink "$claude_home/CLAUDE.md") in
      *AGENTS.md)
        echo "Your CLAUDE.md is a link to an AGENTS.md. Copy what you like from $rules into it instead." >&2
        exit 1
        ;;
    esac
  fi
fi

for home in "$claude_home" "$codex_home"; do
  if [ -d "$home" ]; then
    install_skills "$home"
  fi
done

if [ "$mode" = --with-rules ] || has_import "$claude_home/CLAUDE.md" ||
  points_to "$claude_home/CLAUDE.md" "$rules" || points_to "$codex_home/AGENTS.md" "$rules"; then
  if [ -d "$claude_home" ]; then
    add_import "$claude_home/CLAUDE.md"
  fi
  # Only --with-rules may replace an AGENTS.md. A plain run just puts back a missing link.
  if [ -d "$codex_home" ]; then
    if [ "$mode" = --with-rules ] || { [ ! -e "$codex_home/AGENTS.md" ] && [ ! -L "$codex_home/AGENTS.md" ]; }; then
      link "$rules" "$codex_home/AGENTS.md"
    fi
  fi
else
  echo "Skills are linked. CLAUDE.md and AGENTS.md were left alone (--with-rules adds the rules)."
fi

#!/usr/bin/env bash
# Deploy this repo's Claude Code skills, commands + agents into ~/.claude.
#
# ai_assets is the world-public asset tier; this script installs its skills, slash
# commands and subagents straight into your local Claude Code config without the app:
#
#   ./deploy.sh            # install
#   ./deploy.sh --dry-run  # preview, change nothing
#
# Installs:  skills/    -> ~/.claude/skills/
#            commands/  -> ~/.claude/commands/   (group folders, e.g. claude/move-session.md + .sh)
#            agents/    -> ~/.claude/agents/     (flat <name>.md subagent files)
# Hooks and rules are managed by the management app (settings.json / CLAUDE.md), not
# by this script. Idempotent; override target root with CLAUDE_HOME (default ~/.claude).

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${CLAUDE_HOME:-$HOME/.claude}"
DRY=0
[ "${1:-}" = "--dry-run" ] && DRY=1

run() { if [ "$DRY" = 1 ]; then echo "  [dry-run] $*"; else "$@"; fi; }

install_group() {  # $1 = absolute source dir, $2 = ~/.claude subdir, $3 = label
  local src="$1" dest="$CLAUDE_DIR/$2" n=0
  [ -d "$src" ] || { echo "  ($3: yok, atlandı)"; return 0; }
  run mkdir -p "$dest"
  for item in "$src"/*/; do
    [ -e "$item" ] || continue
    local base; base="$(basename "$item")"
    # A skill may carry an installed node_modules that the repo deliberately does not. The
    # wipe-and-copy below would delete it on every deploy and leave the skill unable to run, so
    # every node_modules under the installed copy is set aside and put back. No skill in this
    # tier carries one today - sm_ai_private_assets' soft-db and avatec-rapor do, which is where
    # this was first needed - and it is kept identical here so the first one that does still works.
    #
    # AT ANY DEPTH, deliberately: a skill may keep its driver at its root or under a subfolder,
    # and a version of this that only looked at the root quietly deleted the second one.
    local keep=""
    local nm
    if [ -d "$dest/$base" ]; then
      local found
      found="$(cd "$dest/$base" && find . -type d -name node_modules -prune 2>/dev/null)"
      if [ -n "$found" ]; then
        keep="$(mktemp -d)"
        printf '%s\n' "$found" | while IFS= read -r nm; do
          [ -n "$nm" ] || continue
          run mkdir -p "$keep/$(dirname "$nm")"
          run mv "$dest/$base/$nm" "$keep/$nm"
        done
      fi
    fi
    run rm -rf "$dest/$base"
    run cp -a "$item" "$dest/$base"
    if [ -n "$keep" ]; then
      (cd "$keep" && find . -type d -name node_modules -prune 2>/dev/null) | while IFS= read -r nm; do
        [ -n "$nm" ] || continue
        run mkdir -p "$dest/$base/$(dirname "$nm")"
        # The destination is cleared first. A repo working tree can carry its own stray
        # node_modules from an old install (untracked, and gitignored), cp -a brings it along, and
        # moving onto a directory that exists nests one inside the other instead of replacing it.
        # The preserved copy is the one that was actually working, so it wins.
        run rm -rf "$dest/$base/$nm"
        run mv "$keep/$nm" "$dest/$base/$nm"
      done
      rm -rf "$keep"
    fi
    echo "  + $2/$base"
    n=$((n + 1))
  done
  echo "  -> $3: $n item(s)"
}

install_files() {  # $1 = absolute source dir, $2 = ~/.claude subdir, $3 = label
  local src="$1" dest="$CLAUDE_DIR/$2" n=0
  [ -d "$src" ] || { echo "  ($3: yok, atlandı)"; return 0; }
  run mkdir -p "$dest"
  for item in "$src"/*.md; do
    [ -f "$item" ] || continue
    local base; base="$(basename "$item")"
    run rm -f "$dest/$base"
    run cp -a "$item" "$dest/$base"
    echo "  + $2/$base"
    n=$((n + 1))
  done
  echo "  -> $3: $n item(s)"
}

echo "ai_assets -> $CLAUDE_DIR$([ "$DRY" = 1 ] && echo '  (dry-run)')"
install_group "$REPO_DIR/skills"   skills   "skills"
install_group "$REPO_DIR/commands" commands "commands"
install_files "$REPO_DIR/agents"   agents   "agents"
echo "Done."

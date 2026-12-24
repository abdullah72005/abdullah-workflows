#!/usr/bin/env bash
# Links the abdullah-claude skill and its agents into ~/.claude. Safe to run again.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
claude="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"

link() {
  local target="$1" path="$2"
  if [ -e "$path" ] || [ -L "$path" ]; then
    if [ "$(readlink -f "$path")" = "$(readlink -f "$target")" ]; then
      echo "ok      $path"
      return
    fi
    echo "stop: $path already exists and is not a link to $target. Move it away, then run again." >&2
    exit 1
  fi
  ln -s "$target" "$path"
  echo "linked  $path"
}

mkdir -p "$claude/skills" "$claude/agents"
link "$repo" "$claude/skills/abdullah-claude"
for agent in "$repo"/agents/ac-*.md; do
  link "$agent" "$claude/agents/$(basename "$agent")"
done

# Report what the workflow needs but this script does not change.
missing() { echo "missing: $1"; }
grep -qE '"baseRef"[[:space:]]*:[[:space:]]*"head"' "$claude/settings.json" 2>/dev/null ||
  missing "\"worktree\": {\"baseRef\": \"head\"} in $claude/settings.json (parallel writers)"
grep -qE '"includeGitInstructions"[[:space:]]*:[[:space:]]*false' "$claude/settings.json" 2>/dev/null ||
  missing "\"includeGitInstructions\": false in $claude/settings.json (keeps commit messages from the reviewer)"
ignore="$(git config --global --path core.excludesfile || echo "${XDG_CONFIG_HOME:-$HOME/.config}/git/ignore")"
for pattern in '.claude/worktrees/' '*tdd_scratch*'; do
  grep -qxF "$pattern" "$ignore" 2>/dev/null || missing "$pattern in $ignore"
done
for file in \
  "$HOME/.agents/skills/abdullah-skills/SKILL.md" \
  "$claude/skills/abdullah-architect/references/handoff-contract.md" \
  "$claude/skills/abdullah-implementer/references/architect-report.md"; do
  [ -f "$file" ] || missing "$file"
done

#!/usr/bin/env bash
# install.sh — install harness-audit skill on ANY OpenCode agent. Idempotent.
# Usage: ./install.sh [--home DIR] | ./install.sh --check
# Does: copy skill -> skills dir. No secrets, no login, no MCP.
set -u
REPO="$(cd "$(dirname "$0")" && pwd)"

doctor() {
  local fail=0
  for c in git; do
    if command -v "$c" >/dev/null; then echo "OK   $c"; else echo "MISS $c (required)"; fail=1; fi
  done
  return $fail
}
[ "${1:-}" = "--check" ] && { doctor; exit $?; }
doctor >/dev/null || { echo "missing requirements (--check for details)"; exit 1; }
HOME_DIR="${1:-$HOME}"
[ "${1:-}" = "--home" ] && HOME_DIR="${2:-$HOME}"
SKILLS_DIR="$HOME_DIR/.config/opencode/skills"

mkdir -p "$SKILLS_DIR/harness-audit"
if [ -f "$SKILLS_DIR/harness-audit/SKILL.md" ] && diff -q "$REPO/skills/harness-audit/SKILL.md" "$SKILLS_DIR/harness-audit/SKILL.md" >/dev/null; then
  echo "skip skill (identical)"
else
  cp "$REPO/skills/harness-audit/SKILL.md" "$SKILLS_DIR/harness-audit/SKILL.md" && echo "skill harness-audit"
fi
echo "done. Next: ask the agent for a harness audit"

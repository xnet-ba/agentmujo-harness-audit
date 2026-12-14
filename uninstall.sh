#!/usr/bin/env bash
# uninstall.sh — remove harness-audit skill. Does NOT touch audit reports.
set -u
HOME_DIR="${1:-$HOME}"
[ "${1:-}" = "--home" ] && HOME_DIR="${2:-$HOME}"
rm -rf "$HOME_DIR/.config/opencode/skills/harness-audit"
echo "removed (audit reports untouched)"

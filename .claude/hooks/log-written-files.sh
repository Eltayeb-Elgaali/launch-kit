#!/usr/bin/env bash
# PostToolUse hook (Edit|Write): append every written file to a log.
set -uo pipefail
command -v jq >/dev/null || exit 0
file=$(jq -r '.tool_input.file_path // empty')
[ -z "$file" ] && exit 0
dir="${CLAUDE_PROJECT_DIR:-.}/.claude/logs"
mkdir -p "$dir"
printf '%s\t%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$file" >> "$dir/written-files.log"
exit 0

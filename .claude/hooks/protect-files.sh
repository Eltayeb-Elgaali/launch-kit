#!/usr/bin/env bash
# PreToolUse hook (Edit|Write): block edits to protected paths.
# Exit 2 = block the action; the stderr message is shown to Claude as the reason.
set -uo pipefail
command -v jq >/dev/null || { echo "jq missing: protect-files hook disabled" >&2; exit 0; }
file=$(jq -r '.tool_input.file_path // empty')
[ -z "$file" ] && exit 0
case "$file" in
  *.env|*.env.*|*/secrets/*|*/.git/*|*id_rsa*|*.pem)
    echo "Blocked: $file is a protected file. Ask the user to edit it manually." >&2
    exit 2 ;;
esac
exit 0

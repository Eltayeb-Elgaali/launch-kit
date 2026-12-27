#!/usr/bin/env bash
# Copies this repo's personal (user-level) examples into ~/.claude/.
# Safe to re-run any time, e.g. right after logging into a fresh sandbox.
set -euo pipefail
cd "$(dirname "$0")/.."

mkdir -p ~/.claude/skills
for dir in examples/user-level/skills/*/; do
  name=$(basename "$dir")
  rm -rf ~/.claude/skills/"$name"
  cp -R "$dir" ~/.claude/skills/"$name"
  echo "Installed skill: $name -> ~/.claude/skills/$name"
done

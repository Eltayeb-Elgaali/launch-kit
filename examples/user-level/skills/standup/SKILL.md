---
name: standup
description: Turn recent git activity in the current repo into a short standup report (done, doing, blockers). Use when I ask for a standup or daily update.
allowed-tools: Bash
---
1. Run `git log --since="1 day ago" --author="$(git config user.name)" --no-merges --pretty=format:'%h %s'`.
   If I give a number of days, use that instead of 1.
2. Run `git status -s` and `git branch --show-current` for work in progress.
3. Write the report in this shape, max 8 lines:
   - Done: what the commits accomplished, grouped by theme (not one line per commit)
   - Doing: the current branch and uncommitted work
   - Blockers: only if the log or status suggests one, otherwise "none"
4. Do not invent work that is not in the log.

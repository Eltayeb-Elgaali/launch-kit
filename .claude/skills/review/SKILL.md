---
name: review
description: Review the current branch diff with the shared checklist in prompts/review.md. Use before opening a pull request.
allowed-tools: Read, Bash
---
Read prompts/review.md and follow it exactly on the diff from `git diff main...HEAD`.
If that diff is empty, use `git diff` (uncommitted changes) instead.

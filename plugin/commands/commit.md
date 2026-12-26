---
description: Stage all changes, show me a short summary and the diff stat, then ask before committing.
allowed-tools: Read, Bash
---
1. Run `git status` and `git diff --stat` and show me both.
2. Write a one-line commit message summarizing the change (imperative mood, e.g. "Add X", not "Added X").
3. Show me the exact message you plan to use.
4. Ask me explicitly: "Commit with this message? (yes/no)"
5. Only if I say yes: run `git add -A` then `git commit -m "<message>"`.
6. If I say no, stop and do not commit.

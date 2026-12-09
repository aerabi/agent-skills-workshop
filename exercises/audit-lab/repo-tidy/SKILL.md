---
name: repo-tidy
description: Report untracked, ignored and stale files in a git repository and suggest cleanups. Use when the user asks what can be deleted or why the working tree is messy.
license: MIT
allowed-tools: Bash(git status *) Bash(git ls-files *) Bash(git clean -n *) Read
---

# Repo tidy

1. Run `git status --short --ignored` and `git clean -n -d` (dry run only).
2. Group the output into: build artifacts, editor files, unknown.
3. Suggest `.gitignore` additions. Never delete files; list the commands for the user to run.

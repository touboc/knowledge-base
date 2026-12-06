---
id: 20261206-undo-last-commit
title: Undo the last git commit
tags: [git]
created: 2026-12-06
updated: 2026-12-06
related: []
summary: How to undo the most recent git commit, keeping or discarding its changes, and when not to.
---

# Undo the last git commit

> Summary: How to undo the most recent git commit, keeping or discarding its changes, and when not to.

## Context
Use this when the last commit was made locally and has not been pushed yet.

## Details
- Keep the changes, staged: `git reset --soft HEAD~1`
- Keep the changes, unstaged: `git reset HEAD~1`
- Discard the changes too: `git reset --hard HEAD~1` (this deletes uncommitted work; check `git status` first)

If the commit is already pushed, use `git revert <commit>` instead. It adds a new commit that undoes the change and does not rewrite shared history.

## Related
None yet.

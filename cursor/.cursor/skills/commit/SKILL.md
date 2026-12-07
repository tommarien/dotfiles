---
name: commit
description: Write conventional commit messages and commit staged changes after the user confirms scope. Use when the user asks to commit, write a commit message, or says "/commit".
disable-model-invocation: true
---

# Commit

1. Run `source .envrc` first if it exists in the repo root.
2. Run `git diff --staged --stat`. If the staged files cover unrelated concerns, propose a split and unstage the unrelated files with `git restore --staged`.
3. Show `git diff --staged` verbatim and wait for approval, unless the user explicitly asked for the commit.
4. Write a conventional commit message: `feat:`, `fix:`, or `chore:` prefix, imperative subject of 72 characters or fewer with no period, then a body of 1-3 terse bullets.
5. Never include `Co-Authored-By` or any AI attribution.
6. After committing, run `git log -1 --format=%B` and check for a `Co-authored-by` line or AI attribution. If one is present, rewrite the message without it, for example with `git commit-tree`, since `git commit --amend` re-added the trailer.
7. Never push.
8. Generate an MR description only if explicitly asked.

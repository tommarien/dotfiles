---
name: commit
description: Write conventional commit messages and commit staged changes after the user confirms scope. Use when the user asks to commit, write a commit message, or says "/commit".
disable-model-invocation: true
---

# Commit

1. Run `source .envrc` first if it exists in the repo root.
2. Show `git diff --staged` and confirm scope with the user before committing.
3. Write a conventional commit message: `feat:`, `fix:`, or `chore:` prefix, imperative subject of 72 characters or fewer with no period, then a body of 1-3 terse bullets.
4. Never include `Co-Authored-By` or any AI attribution.
5. Generate an MR description only if explicitly asked.

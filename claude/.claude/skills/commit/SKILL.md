---
name: commit
description: Commit Skill
model: haiku
disable-model-invocation: true
---

# Commit Skill

1. Run `source .envrc` first if present in root.
2. Run `git diff --staged --stat`. If the staged files cover unrelated concerns, propose a split and unstage the unrelated files with `git restore --staged`.
3. Ask me to review the staged changes and wait for approval, unless I explicitly asked for the commit.
4. Write a conventional commit message.
5. NEVER include Co-Authored-By or any Claude attribution.
6. After committing, run `git log -1 --format=%B` and check for a `Co-authored-by` line or AI attribution. If one is present, rewrite the message without it, for example with `git commit-tree`, since `git commit --amend` re-added the trailer.
7. Never push.
8. Generate MR description only if explicitly asked.

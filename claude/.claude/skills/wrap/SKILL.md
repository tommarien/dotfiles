---
name: wrap
description: Wrap up a work session — log decisions, done work, and open items into the ticket's ZenNotes project note.
disable-model-invocation: true
---

# Wrap Skill

Target: `$ARGUMENTS` (ticket key or note name). If empty, derive the key from the current branch (`git branch --show-current`); if still none, ask.

1. **Find the note**: `Bash find` the memory vault's `project/` for a note matching the key; read it. If none exists, create `project/<KEY>.md` (memory note format from global CLAUDE.md).
2. **Gather** from this conversation and `git log <base>..HEAD --oneline` (base = main branch):
   - **Decided** — decision + why. Highest priority; never drop the reasoning.
   - **Rejected** — approaches tried or considered and dropped, with why.
   - **Done** — one line per change, commit hash where available.
   - **Open / next** — unresolved questions, blockers, next concrete step.
3. **Append** a `## Log — YYYY-MM-DD` section to the note with those four headings; omit empty ones. Terse bullets, no code blocks, no implementation walkthroughs.
4. **Correct stale facts**: if a decision contradicts something earlier in the note, update or strike that earlier text in place rather than leaving both.
5. **Promote** learnings that outlive the ticket (tooling gotchas, library behaviour, user preferences) into their own `reference/` or `feedback/` note, and `[[wikilink]]` it from the log.
6. **Index**: update the note's one-line entry in `MEMORY.md` (add it if new) to reflect current status.
7. Report only the note path(s) touched — no summary of the content.

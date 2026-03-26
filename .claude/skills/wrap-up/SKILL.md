---
name: wrap-up
description: End session cleanly - commit, update docs, capture lessons
version: 1.0.0
tags: [session-management, documentation]
---

## Overview

End every work session cleanly. Runs a checklist to ensure artifacts are complete, changes are committed, NEXT.md is updated, and any lessons or solutions are captured.

---

## Checklist (run in order)

### 1. Verify Artifacts Complete

Check that what was planned for this session was actually completed:
- Did this session create or update PRDs? Verify the files exist and are not stubs.
- Did this session create specs or prototypes? Verify file existence.
- Did this session complete items from NEXT.md? Identify which ones.

If anything is incomplete, note it — do not silently drop it.

### 2. Commit Changes

Stage and commit all session changes:

```bash
git status
git add [specific files — never git add -A blindly]
git commit -m "[type]: [description]

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>"
```

Conventional commit types for PM work:
- `docs`: PRDs, specs, decisions, guides, NEXT.md
- `feat`: new module scaffolding, new templates
- `fix`: corrections to existing docs
- `chore`: cleanup, archiving, renaming

Do not commit `.env` files, credentials, or generated artifacts that should be `.gitignored`.

### 3. Update NEXT.md

- Remove items completed this session (or mark `[x]` if using checkbox format).
- Add any new tasks discovered during the session.
- Update milestone status if the milestone changed.
- Keep NEXT.md lean — no completed items lingering.

### 4. Doc Freshness Check

Run through these questions:

| Question | Action if Yes |
|----------|---------------|
| Did this session create a new module? | Verify `modules/[name]/README.md` exists and has a status |
| Did this session make a decision? | Verify it's in `docs/decisions/` — if not, run `/decision-log` |
| Did this session solve a non-trivial problem? | Run `/compound` to capture it |
| Did this session complete NEXT.md items? | Verify they are removed from NEXT.md |
| Did this session change a template? | Note which template changed for future reference |

### 5. Capture Lessons

Ask: "Were there any corrections, surprises, or patterns worth remembering?"

- If yes: run `/lessons` to add them.
- If no: confirm "No new lessons this session."

---

## End State

After wrap-up, confirm:
- Git status is clean (or only intentionally untracked files remain)
- NEXT.md reflects current state
- Any decisions or solutions from this session are logged
- No artifacts left as empty stubs unless intentional

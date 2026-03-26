---
name: next
description: Auto-continue from last session
version: 1.0.0
tags: [session-management, automation]
---

## Overview

Read NEXT.md, load the relevant context for the highest-priority task, and start working on it immediately. Auto-continues where the last session left off without asking what to do.

---

## Workflow

1. Read `NEXT.md` in full.
2. Identify the highest-priority incomplete task:
   - Look for items marked `[~]` (in-progress) first — continue those before starting new work.
   - If nothing is in-progress, take the top item from the next priority section.
3. Load only the context needed for that task:
   - If it's a PRD task: read the relevant `modules/[name]/prd.md`
   - If it's a decision: read `docs/decisions/` recent entries
   - If it's a module task: read `modules/[name]/README.md`
   - Do NOT load all modules or all docs.
4. State what you are about to work on and begin.

---

## Rules

- Do not ask "what would you like to work on?" — this skill auto-selects and starts.
- If the highest-priority task is ambiguous or blocked, state why and ask the user for clarification before proceeding.
- If NEXT.md is empty or not found, report it and stop — do not guess what to work on.
- If a task requires a plan session (creating an epic), note that and switch to planning mode rather than implementing.

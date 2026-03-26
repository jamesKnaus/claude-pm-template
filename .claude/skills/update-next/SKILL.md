---
name: update-next
description: Update NEXT.md with completed work
version: 1.0.0
tags: [task-management, documentation]
disable-model-invocation: true
---

## Overview

Update NEXT.md after completing work. Direct edit only — no sub-agents, no model invocations. Fast and lightweight.

---

## Workflow

1. Ask the user (if not already known from context):
   - What was accomplished this session?
   - Are there any new tasks to add?
   - Did the milestone change?

2. Read `NEXT.md` in full.

3. Make the following edits using the Edit tool directly:
   - Remove completed tasks (do not archive — just remove to keep NEXT.md lean)
   - Add new tasks discovered during the session
   - Update milestone name or status if it changed
   - Reorder tasks by priority if the user specifies a new order

4. Confirm: "NEXT.md updated."

---

## Rules

- Use the Edit tool directly. Do not spawn any sub-agents.
- Keep NEXT.md concise — completed items are removed, not marked done and left.
- Do not add detailed notes to NEXT.md — it is a task list, not a journal. If detail is needed, link to an epic file or doc.
- If a task links to an epic (`.claude/epics/[name].md`), do not remove it until the epic is fully complete.
- One-line entries only for inline tasks. Multi-session work belongs in an epic.

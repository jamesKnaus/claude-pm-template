---
name: status
description: Show next tasks from NEXT.md
version: 1.0.0
tags: [status, tasks]
---

## Overview

Read NEXT.md and display current priorities and tasks. Tells you what is pending and what the next priority is.

---

## Workflow

1. Read `NEXT.md` in full.
2. Report:
   - Current milestone (from header or first section)
   - In-progress items (anything marked as active)
   - Next priority task(s)
   - Backlog count (how many items are queued)
3. Keep the output concise — a list, not an essay.

---

## Output Format

```
Milestone: [Current milestone name]

In Progress:
- [item]

Next Up:
- [item] (highest priority)
- [item]

Backlog: X items queued
```

If NEXT.md does not exist: "NEXT.md not found. Run `/pm` to assess project state."
If NEXT.md is empty: "NEXT.md is empty. Run `/pm` to check project health or add tasks manually."

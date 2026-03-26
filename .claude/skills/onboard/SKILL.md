---
name: onboard
description: Quick onboarding - review project status and next tasks
version: 1.0.0
tags: [onboarding, context]
---

## Overview

Get oriented quickly at the start of a session. Reads only what's necessary — NEXT.md and a light scan of context. Does NOT load full guides, all modules, or entire docs directory.

Token budget: ~90 tokens for reads.

---

## Workflow

1. Read `NEXT.md` — current priorities, in-progress items, and backlog (light read).
2. Do NOT reload CLAUDE.md — it is already in context.
3. Do NOT read all modules — only check module count and any flagged as blocked.
4. Quick health scan (3 checks only):
   - How many modules exist? (`ls modules/ | wc -l`)
   - Are there any PRDs flagged as stale or missing in NEXT.md?
   - Any relevant solutions in `docs/solutions/` mentioned in NEXT.md?
5. Summarize:
   - Current milestone (from NEXT.md header or first section)
   - Immediate next tasks (top 3 from NEXT.md)
   - Any blockers or flags noted in NEXT.md
6. Ask: "What would you like to work on?"

---

## Rules

- This skill is for fast orientation only. Do not do work in this skill.
- If the user needs deep context on a module, suggest `/module [name]` after onboarding.
- If NEXT.md does not exist or is empty, say so and suggest running `/pm` to assess state.
- Prefer a 2–3 sentence summary over a long report. Brevity is the goal.

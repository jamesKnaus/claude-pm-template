# Solutions Knowledge Base

This directory is a searchable knowledge base of problems solved during this project. It is built by running `/compound` after a non-trivial problem is resolved.

---

## What Goes Here

A "solution" is a problem that:
- Took meaningful effort to resolve (more than a few minutes)
- Is likely to recur in this project or similar projects
- Has a clear pattern — "if you see X, do Y"

Solutions are more detailed than `lessons.md` entries. Where lessons.md has a one-paragraph pattern, solutions/ has the full context, root cause, and step-by-step fix.

---

## How to Add an Entry

Run `/compound` in Claude Code after solving a non-trivial problem. It will ask you to describe:
- The problem (what went wrong or what was unclear)
- The root cause (why it happened)
- The solution (step-by-step)
- Prevention (how to avoid it next time)

The entry is saved here with a date and category tag.

---

## Categories

Organize entries in subdirectories by category:

```
docs/solutions/
  ├── requirements/     # Requirements gathering and PRD problems
  ├── process/          # Workflow and session management problems
  ├── stakeholder/      # Stakeholder alignment and communication problems
  ├── prototype/        # Prototype creation problems
  └── general/          # Doesn't fit another category
```

Create subdirectories as needed. If a solution spans categories, put it in the most relevant one and add a note.

---

## Format

Each solution file uses this structure:

```markdown
# [Problem Title]

**Category:** [requirements / process / stakeholder / prototype / general]
**Date:** YYYY-MM-DD
**Status:** Active

## Problem

[Describe what went wrong or what was unclear]

## Root Cause

[Why it happened]

## Solution

[Step-by-step fix]

## Prevention

[How to avoid this next time — rule or checklist]
```

---

## Searching Solutions

Run `/recall` to search past sessions and solutions by keyword or semantic query.

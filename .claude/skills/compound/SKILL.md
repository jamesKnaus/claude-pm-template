---
name: compound
description: Capture problem solutions as structured knowledge base entries
version: 1.0.0
tags: [documentation, knowledge-base, problem-solving]
---

## Overview

After solving a non-trivial problem, capture the solution as a structured knowledge base entry in `docs/solutions/`. This prevents solving the same problem twice and builds institutional knowledge over time.

Only capture non-trivial solutions — not obvious fixes. If you spent more than 10 minutes on it, it's worth capturing.

---

## When to Run

Run `/compound` after:
- Solving a confusing process issue
- Resolving a stakeholder communication breakdown
- Figuring out a requirements conflict or tradeoff
- Working around a tool or workflow limitation
- Completing a research spike that produced non-obvious findings

Do NOT run for:
- Simple fixes (typo, obvious config change)
- Issues already documented elsewhere
- One-off situations unlikely to recur

---

## Categories

Pick the most appropriate category for the solution file path:

| Category | Path | Use For |
|----------|------|---------|
| requirements | `docs/solutions/requirements/` | Requirements conflicts, MoSCoW tradeoffs, acceptance criteria patterns |
| process | `docs/solutions/process/` | Workflow issues, session management, planning patterns |
| stakeholder | `docs/solutions/stakeholder/` | Communication patterns, update formats, alignment techniques |
| prototype | `docs/solutions/prototype/` | HTML/CSS patterns, layout approaches, browser quirks |
| general | `docs/solutions/general/` | Cross-cutting concerns that don't fit other categories |

---

## Workflow

1. Ask the user (if not already known): What was the problem? What was the solution?
2. Determine the category and generate a slug: `[category]/[short-kebab-description].md`
3. Use the **Write tool directly** (no sub-agents) to create `docs/solutions/[category]/[slug].md`
4. Confirm: "Captured to docs/solutions/[category]/[slug].md"

---

## Solution File Format

```markdown
---
title: [Short descriptive title]
category: [requirements | process | stakeholder | prototype | general]
discovered: [YYYY-MM-DD]
severity: [high | medium | low]
tags: [comma, separated, tags]
---

## Problem

[Describe the problem clearly. What was happening? What were the symptoms?]

## Investigation

[What did you try? What did you observe? How did you narrow it down?]

## Root Cause

[What was actually causing the problem?]

## Solution

[Exactly what fixed it. Be specific — include file names, commands, or text changes.]

## Prevention

[How to avoid this problem in the future. What to check first next time.]

## Related

- [Link to related doc, decision, or solution if applicable]
```

---

## Rules

- Write the solution file using the Write tool directly — do not spawn a sub-agent for this.
- Create the category subdirectory if it does not exist.
- The "Solution" section must be actionable — someone reading it cold should be able to reproduce the fix.
- After writing, suggest updating `lessons.md` if the lesson is broadly applicable: "Consider adding a lesson entry with `/lessons`."

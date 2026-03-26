---
name: lessons
description: View or add to lessons learned
version: 1.0.0
tags: [documentation, lessons]
---

## Overview

View or add to the project's lessons learned log in `lessons.md`. Lessons are short, actionable patterns — the distilled wisdom from past sessions.

---

## Workflow

1. Ask the user: "Are you viewing lessons or adding one?"
   - If the intent is clear from context (e.g., they just solved something), proceed to the appropriate mode.

2. Read `lessons.md` in full.

---

## View Mode

After reading `lessons.md`:
- If the user is looking for something specific: summarize relevant lessons that match their question.
- If browsing: display the most recent 10 entries in a clean format.
- Suggest: "Run `/compound` to capture the full solution with more detail."

---

## Add Mode

After reading `lessons.md`:
1. Ask the user for:
   - Title: short, imperative phrase (e.g., "Always check X before Y")
   - Pattern: what situation triggers this lesson
   - Fix: the correct approach
2. Append to `lessons.md` using this format:

   ```markdown
   ### [Title]
   **Pattern:** [When/what situation]
   **Fix:** [The correct approach]
   **Discovered:** [YYYY-MM-DD]
   ```

3. Keep lessons concise — each entry should fit in 4 lines. If it needs more, use `/compound` instead.
4. Confirm: "Added lesson: [Title]"

---

## Rules

- Do not paraphrase or rewrite existing lessons — append only.
- Lessons are facts and patterns, not opinions.
- If the lesson is already captured (check before appending), say so and skip.
- Maximum 30 active lessons in `lessons.md` — if at 30, suggest retiring the oldest before adding.

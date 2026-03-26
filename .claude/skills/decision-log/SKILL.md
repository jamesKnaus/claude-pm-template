---
name: decision-log
description: Track project decisions in ADR format
version: 1.0.0
tags: [decisions, adr, documentation]
examples:
  - trigger: /decision-log
    description: Log a new decision
  - trigger: /decision-log list
    description: List all decisions
  - trigger: /decision-log [NNN]
    description: View a specific decision
---

## Overview

Track project decisions using Architectural Decision Record (ADR) format. Decisions live in `docs/decisions/NNN-kebab-case-title.md`.

---

## Create Mode (`/decision-log`)

1. Scan `docs/decisions/` to find the highest existing NNN number. Next decision = highest + 1. Start at 001 if none exist.
2. Create `docs/decisions/` directory if it does not exist.
3. Read `templates/decision-log-template.md` if it exists; otherwise use the built-in template below.
4. Ask the user:
   - What decision was made? (One sentence title)
   - What was the context / problem that needed a decision?
   - What options were considered? (List them)
   - What was chosen and why?
   - What are the consequences (positive and negative)?
   - Status: Proposed / Accepted / Deprecated / Superseded
5. Generate the ADR file at `docs/decisions/[NNN]-[kebab-case-title].md`.
6. Confirm: "Logged decision [NNN]: [title]"

Built-in ADR template:
```markdown
# [NNN] [Title]

**Status:** [Proposed | Accepted | Deprecated | Superseded by [NNN]]
**Date:** [YYYY-MM-DD]

## Context

[What is the issue that is motivating this decision or change?]

## Options Considered

1. **[Option A]** — [brief description and tradeoffs]
2. **[Option B]** — [brief description and tradeoffs]
3. **[Option C]** — [brief description and tradeoffs]

## Decision

[What was chosen and a brief explanation of why.]

## Consequences

**Positive:**
- [outcome]

**Negative / Tradeoffs:**
- [outcome]

## References

- [link or doc, if any]
```

---

## List Mode (`/decision-log list`)

1. Glob `docs/decisions/*.md`.
2. Read only the first 5 lines of each file to extract: Number, Title, Status, Date.
3. Output a table:

   ```
   NNN   Title                          Status      Date
   ──────────────────────────────────────────────────────
   001   Use PostgreSQL for storage      Accepted    2024-01-15
   002   Defer mobile app to Phase 2     Accepted    2024-01-22
   003   Switch from REST to GraphQL     Superseded  2024-02-01
   ```

4. Total count at the bottom.

---

## View Mode (`/decision-log [NNN]`)

1. Find `docs/decisions/[NNN]-*.md` (glob by number prefix).
2. Read and display the full content.
3. If not found: list closest matches and suggest `/decision-log list`.

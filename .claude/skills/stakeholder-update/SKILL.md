---
name: stakeholder-update
description: Generate stakeholder status reports
version: 1.0.0
tags: [status-report, stakeholder, communication]
examples:
  - trigger: /stakeholder-update
    description: Generate a stakeholder update from current project state
---

## Overview

Generate a stakeholder status report by synthesizing current project state from NEXT.md, git history, module statuses, and recent decisions. Outputs a polished, non-technical update suitable for sharing with stakeholders.

---

## Workflow

1. **Gather data** (parallel reads):
   - Read `NEXT.md` — completed items (since last report), in-progress, backlog
   - Run `git log --oneline --since="2 weeks ago"` — recent commit history
   - Glob `modules/*/README.md` — scan for Status fields (read first 10 lines only per file)
   - Glob `docs/decisions/*.md` — scan for recent decisions (last 5 lines of each to find Date)

2. **Read template:**
   - Read `templates/stakeholder-update-template.md` if it exists
   - If not, use the built-in structure below

3. **Generate report** following template structure:
   - Executive Summary (2–3 sentences: where we are, key accomplishments, next focus)
   - Completed This Period (bulleted list from NEXT.md completed items + recent commits)
   - In Progress (what is actively being worked on)
   - Upcoming (next 2 weeks from NEXT.md backlog)
   - Decisions Made (any new decision log entries)
   - Risks / Blockers (from risks.md files or NEXT.md blockers)
   - Module Status Table (Name | Status | % Complete estimate)

4. **Ask user:**
   - "What time period does this cover?" (default: last 2 weeks)
   - "Any specific accomplishments to highlight not in git history?"
   - "Any blockers or risks to call out?"
   - "Where to save? (a) Print here only, (b) Save to docs/updates/YYYY-MM-DD.md"

5. **Output or save** based on user choice.

---

## Built-in Template Structure

```markdown
# Project Status Update — [Date]

**Period:** [Start Date] – [End Date]
**Prepared by:** [Author]

## Executive Summary

[2–3 sentences. Non-technical. Where we are, what we accomplished, what's next.]

## Completed This Period

- [Item]
- [Item]

## In Progress

- [Item] — [brief status note]

## Upcoming (Next 2 Weeks)

- [Item]

## Decisions Made

- [Decision title] — [one sentence summary] (see docs/decisions/NNN)

## Risks & Blockers

| Risk/Blocker | Severity | Mitigation |
|--------------|----------|------------|
| [item]       | High/Med/Low | [action] |

## Module Status

| Module    | Status      | Notes        |
|-----------|-------------|--------------|
| [name]    | [status]    | [note]       |
```

---

## Rules

- Write for a non-technical audience. Avoid jargon.
- Focus on outcomes and impact, not implementation details.
- If a blocker exists, always include a mitigation or next step.
- Do not fabricate data — only use what is found in files and git history.

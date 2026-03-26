---
name: epic
description: Scaffold a new epic file with execution tables
version: 1.0.0
tags: [planning, epics]
---

## Overview

Scaffold a new epic file for a multi-session piece of work. Epics live in `.claude/epics/[kebab-name].md`. This is a plan-session artifact — no content changes (no modules, PRDs, or docs modified).

---

## Workflow

1. Ask the user:
   - Epic name (will become the filename slug)
   - Goal: 1–2 sentences describing what this epic produces
   - Estimated number of sessions
   - Is this team-based? (parallel sub-agents or sequential solo work?)

2. Read `NEXT.md` to understand current project context (milestone, active work, recent completions).

3. Read `templates/epic-template.md` if it exists; otherwise use the built-in structure below.

4. Create `.claude/epics/[kebab-name].md` with:
   - Epic name and goal
   - Modules Affected (which `modules/*/` directories will be touched)
   - Artifacts to Produce (list of files that will be created or updated)
   - Tasks with dependencies (what blocks what)
   - Self-contained session brief per task
   - Execution Table with model routing
   - Verification criteria (how to confirm the epic is done)
   - If team-based: Team Execution Block (agent table, file ownership matrix, spawn prompt template)

5. Update `NEXT.md`:
   - Add a one-line entry linking to the epic: `[ ] [Epic name] — see .claude/epics/[kebab-name].md`
   - Do not add all the epic detail to NEXT.md — the link is sufficient.

6. Confirm: "Epic created at .claude/epics/[kebab-name].md and linked in NEXT.md. This is a plan session artifact — no content changes were made."

---

## Built-in Epic Structure

```markdown
# Epic: [Name]

**Goal:** [1–2 sentences. What does this epic produce and why?]
**Milestone:** [Which NEXT.md milestone does this belong to?]
**Estimated sessions:** [N]

## Modules Affected

- `modules/[name]/` — [what changes]

## Artifacts to Produce

- [ ] `modules/[name]/prd.md`
- [ ] `docs/decisions/NNN-[title].md`
- [ ] [other files]

## Tasks

### Task 1: [Name]
**Depends on:** None
**Session type:** Execute

[Self-contained brief. Include: what to do, which files to touch, what success looks like. An agent executing this task has zero prior context — the brief must stand alone.]

### Task 2: [Name]
**Depends on:** Task 1
**Session type:** Execute

[Brief...]

## Execution Table

| Step | Task | Model | Parallel? |
|------|------|-------|-----------|
| 1 | [Task 1 name] | Sonnet | No |
| 2 | [Task 2 name] | Haiku | With step 3 |
| 3 | [Task 3 name] | Haiku | With step 2 |

## Verification

- [ ] [Criterion 1: specific, checkable]
- [ ] [Criterion 2]
```

---

## Rules

- This skill creates only the epic file and updates NEXT.md. Zero other changes.
- Model routing in the Execution Table is mandatory. Default: Haiku for reads/docs, Sonnet for writing new content, Opus for architecture decisions (main thread only).
- Session briefs must be self-contained — agents have no conversation history.
- If the work spans >5 sessions, consider splitting into two epics.

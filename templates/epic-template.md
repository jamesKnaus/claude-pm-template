# Epic: [Name]

**Goal:** [1-2 sentence goal — what will exist when this epic is done that doesn't exist now?]
**Sessions:** [N] execute sessions
**Created:** YYYY-MM-DD

---

## Context
[Why this work is needed. What problem it solves. What triggered this epic. Include any relevant background a fresh agent would need to understand without prior context.]

## Modules Affected
- `modules/[name]` — [what changes and why]
- `modules/[name]` — [what changes and why]

## Artifacts to Produce

| Artifact | Type | Module |
|----------|------|--------|
| [PRD for X] | PRD | [module] |
| [Spec for Y] | Spec | [module] |
| [Prototype for Z] | Prototype | N/A |
| [Decision for W] | ADR | N/A |

---

## Session 1: [Title]

**Goal:** [1 sentence — what does this session deliver?]

### Deliverables
- [Artifact 1 — be specific about file path and format]
- [Artifact 2]

### Context for Agent
[Everything a fresh agent needs to execute this session. No outside reading required. Include:]
- Relevant file paths to read before starting
- Key decisions already made
- Constraints and non-goals
- Any design references or examples to follow

### Execution Table

| Step | Task | Model | Parallel? |
|------|------|-------|-----------|
| 1 | [Research / explore task] | Haiku | With step 2 |
| 2 | [Research / explore task] | Haiku | With step 1 |
| 3 | [Write / implement task] | Sonnet | Sequential |
| 4 | [Secondary write task] | Sonnet | With step 5 |
| 5 | [Update docs / types] | Haiku | With step 4 |

### Verification
- [ ] [Specific check — e.g., "PRD follows template format"]
- [ ] [Specific check — e.g., "All MoSCoW priorities assigned"]
- [ ] [Specific check — e.g., "Cross-references to other docs are valid"]
- [ ] NEXT.md updated to reflect session completion

---

## Session 2: [Title]

**Goal:** [1 sentence]

### Deliverables
- [Artifact 1]
- [Artifact 2]

### Context for Agent
[Self-contained context for this session. Assume the agent has no prior conversation history.]

### Execution Table

| Step | Task | Model | Parallel? |
|------|------|-------|-----------|
| 1 | [Task] | Haiku | With step 2 |
| 2 | [Task] | Haiku | With step 1 |
| 3 | [Task] | Sonnet | Sequential |

### Verification
- [ ] [Specific check]
- [ ] [Specific check]
- [ ] NEXT.md updated

---

(Repeat Session N sections as needed)

---

## Deferred Items
[Items explicitly out of scope for this epic — record them so they don't creep back in]

- [Item] — deferred because [reason], candidate for [future epic/sprint]
- [Item] — deferred because [reason]

## End State
[What "done" looks like when all sessions are complete. Be concrete — what files exist, what passes, what a reviewer would check.]

---
*Created from `templates/epic-template.md`*

# Planning Strategy Guide

Deep-dive guide for PM planning work. Load this when you need to create or refine a plan for a multi-artifact PM task.

---

## When to Plan vs Just Start

### Plan When:
- Multiple modules are affected (changes ripple across the system)
- Requirements are unclear or need stakeholder alignment first
- 3 or more artifacts need to be produced
- A decision with long-term consequences must be made
- You're unsure what "done" looks like
- The work involves external dependencies or handoffs

### Just Start When:
- Single artifact update following an existing pattern
- Small task with clear scope (update one section of a PRD, add an ADR entry)
- You already know exactly what to write and where
- The task is a direct edit with no downstream effects

**Decision Rule:** If you can describe every artifact, its contents, and verification in one sentence each — just start. If any of those answers require more thought — plan first.

---

## Writing Plans That Enable 1-Shot Execution

A good plan means Claude (or a sub-agent) can execute without stopping to ask questions. Every ambiguity resolved up front is a round-trip saved.

### The 1-Shot Plan Template (PM Adapted)

```markdown
## Objective
One sentence: what is being produced and why.

## Success Criteria
- [ ] Artifact X exists and passes review checklist
- [ ] Cross-references to Module Y are consistent
- [ ] Stakeholder needs from interview notes are covered
- [ ] No requirement IDs are duplicated

## Context
- Relevant existing documents: [list paths]
- Decisions already made: [ADR-001, ADR-002]
- Constraints: [timeline, scope, stakeholders]
- Out of scope: [explicit exclusions]

## Approach
Step-by-step narrative of how the work will be done.
Reference specific files, sections, and patterns to follow.

## Artifacts to Produce
| Artifact | Path | Template | Owner |
|----------|------|----------|-------|
| Feature PRD | modules/auth/prd.md | templates/prd-template.md | - |
| Requirements list | modules/auth/requirements.md | templates/requirements-template.md | - |
| ADR | decisions/ADR-003-auth-approach.md | templates/adr-template.md | - |

## Execution Table
| Step | Task | Model | Parallel? |
|------|------|-------|-----------|
| 1 | Read existing module docs, identify gaps | Haiku | With step 2 |
| 2 | Review interview notes, extract requirements | Haiku | With step 1 |
| 3 | Draft requirements list | Sonnet | Sequential |
| 4 | Draft feature PRD from requirements | Sonnet | Sequential |
| 5 | Write ADR for key decisions | Haiku | With step 6 |
| 6 | Update NEXT.md and cross-references | Haiku | With step 5 |

## Verification
- [ ] Requirements completeness checklist passed (see guides/requirements-gathering.md)
- [ ] PRD review checklist passed (see templates/prd-template.md)
- [ ] All cross-references resolve to real files
- [ ] NEXT.md updated to reflect completed tasks
```

---

## The Two-Claude Review Pattern

**Use case:** High-stakes PRDs, module specs with cross-cutting concerns, or decisions that are hard to reverse.

**How it works:**
1. Claude A creates the artifact (PRD, spec, requirements list)
2. Claude B reviews it using a challenge prompt
3. Gaps, conflicts, and missing edge cases are surfaced before stakeholders see it

**Challenge prompts for PM artifacts:**

For PRDs:
```
Review this PRD as a skeptical senior PM. Identify:
- Missing edge cases or user scenarios
- Unstated assumptions that could break implementation
- Conflicting requirements within the doc
- Non-functional requirements that are absent
- Success metrics that are unmeasurable
- Out-of-scope items that crept in
```

For Requirements:
```
Review these requirements as a QA engineer. For each requirement, ask:
- Is this testable? How would you verify it?
- Is it ambiguous? Could two engineers implement it differently?
- Does it conflict with any other requirement here?
- Is the priority (MoSCoW) justified?
```

For Decisions (ADRs):
```
Challenge this decision. Argue the strongest case for the alternative options.
What context could change that would make this decision wrong?
What are the top 3 risks of choosing this option?
```

---

## Planning for Verification

Every step in an execution table should have a verify criterion, not just a deliverable.

**Bad step:**
```
| 3 | Draft requirements list | Sonnet | Sequential |
```

**Good step:**
```
| 3 | Draft requirements list; verify: IDs are unique, MoSCoW assigned to each, no solution-first language | Sonnet | Sequential |
```

**Verification types for PM work:**

| Type | What to Check |
|------|--------------|
| Completeness | All sections of template filled, no TBDs left |
| Consistency | Terms used the same way throughout, IDs don't conflict |
| Traceability | Each requirement links to a stakeholder need or business goal |
| Feasibility | Requirements don't contradict known constraints |
| Cross-reference | Every doc link resolves to a real file at the stated path |

---

## Complete Example: "Define requirements for user dashboard module"

```markdown
## Objective
Produce a requirements list and feature PRD for the user dashboard module, based on stakeholder
interview notes in research/user-dashboard-interviews.md.

## Success Criteria
- [ ] Requirements list exists at modules/dashboard/requirements.md
- [ ] Feature PRD exists at modules/dashboard/prd.md
- [ ] All requirements have IDs in DASH-F-NNN / DASH-NF-NNN format
- [ ] All requirements have MoSCoW priority
- [ ] PRD covers all 3 stakeholder personas from interview notes
- [ ] No cross-reference links are broken

## Context
- Interview notes: research/user-dashboard-interviews.md
- Existing modules to avoid duplicating: modules/auth/, modules/notifications/
- Decisions already made: ADR-001 (single-page dashboard, no sub-navigation)
- Out of scope: mobile layout (Phase 2), export functionality (separate module)

## Artifacts to Produce
| Artifact | Path | Template |
|----------|------|----------|
| Requirements | modules/dashboard/requirements.md | templates/requirements-template.md |
| Feature PRD | modules/dashboard/prd.md | templates/prd-template.md |

## Execution Table
| Step | Task | Model | Parallel? |
|------|------|-------|-----------|
| 1 | Read interview notes, extract needs | Haiku | With step 2 |
| 2 | Read existing modules, find overlaps | Haiku | With step 1 |
| 3 | Draft requirements list with IDs + MoSCoW | Sonnet | Sequential |
| 4 | Run requirements review checklist | Haiku | Sequential |
| 5 | Draft PRD from requirements | Sonnet | Sequential |
| 6 | Run PRD completeness check | Haiku | Sequential |
| 7 | Update NEXT.md, add cross-refs | Haiku | Sequential |

## Verification
- [ ] `modules/dashboard/requirements.md` exists
- [ ] `modules/dashboard/prd.md` exists
- [ ] All DASH-* IDs are unique (no duplicates)
- [ ] PRD section "Personas" references all 3 from interview notes
- [ ] ADR-001 is cited in PRD constraints section
- [ ] NEXT.md no longer lists "Dashboard requirements" as open
```

---

## When to Re-Plan vs Push Forward

### Re-plan when:
- A new constraint surfaces that invalidates 2+ steps
- The scope expands (stakeholder adds a requirement that affects multiple modules)
- A dependency you assumed was resolved turns out not to be
- You're 3 steps in and realize the approach is wrong

### Push forward when:
- A single step is harder than expected but the plan is still valid
- You discover a minor gap (add it to the artifact, note it in verification)
- A cross-reference is missing but fixable in place

**Rule of thumb:** If the plan's objective is still valid and most steps still apply — push forward, patch in place. If the objective itself needs to change — re-plan.

---

## Plan Templates

### Feature PRD Plan
Use when: A new feature needs full documentation from scratch.
Steps: Extract requirements from interviews → draft requirements → draft PRD → two-Claude review → update NEXT.md.

### Module Spec Plan
Use when: A new module needs a complete spec (requirements + PRD + architecture notes).
Steps: Audit existing modules for overlap → define module boundaries → requirements list → PRD → ADR for key decisions → cross-reference audit.

### Research Plan
Use when: You need to gather information before any artifacts can be created.
Steps: Define research questions → identify sources → read/synthesize → produce research notes in `research/` → extract decisions or requirements → update NEXT.md.

---

## Common Planning Mistakes

**Vague steps** — "Write the PRD" is not a step. "Draft PRD sections 1-4 following templates/prd-template.md, using requirements from modules/auth/requirements.md" is a step.

**No verification criteria** — A step without a check is a step you can't confirm is done. Every step needs at least one verify condition.

**Over-planning** — If you spend more time planning than executing, the plan is too detailed. A plan for a 2-hour task should take 15 minutes to write.

**Planning in isolation** — Check existing modules for overlap before writing new requirements. Check existing ADRs before making new decisions. Plans that ignore existing docs create conflicts.

**Skipping the execution table** — The table forces you to think about model routing, parallelism, and sequencing. Without it, execution is ad hoc and inefficient.

**Not capturing "out of scope"** — Explicit exclusions prevent scope creep during execution. If it's not in scope, write it down.

# Prompting Techniques Guide

Deep-dive guide for getting high-quality PM outputs from Claude. Load this when you need to prompt effectively for requirements, PRDs, specs, or reviews.

---

## Challenge Mode

The fastest way to improve a PM artifact is to have Claude attack it.

### "Grill me on this PRD"

```
I have a PRD draft at [path]. Grill me on it. Find:
- Requirements that are untestable or unmeasurable
- Edge cases I haven't considered
- Unstated assumptions that could cause implementation surprises
- Missing non-functional requirements (performance, security, accessibility)
- Scope that crept in beyond the stated objective
- Conflicting requirements within the same document
- Personas or user flows that aren't covered

Be direct. Prioritize the most serious gaps first.
```

### PRD Review Template

```
Review [path] as a skeptical senior PM. For each issue found:
- State the problem clearly (1 sentence)
- Point to the specific section or requirement
- Suggest how to fix it (1-2 sentences)

Focus on: completeness, consistency, feasibility, and testability.
Do not suggest adding scope — only flag gaps in what's already here.
```

### Spec Review Template

```
Review [path] as an engineer who will implement this.
For each ambiguity or gap:
- What question would you have to ask before starting?
- What assumption would you have to make if you didn't ask?

Flag anything where two engineers might implement it differently.
```

### Decision Review Template

```
Challenge the decision in [path].
1. Make the strongest case for each alternative option considered.
2. What context or constraint would make this decision wrong?
3. What are the top 3 risks of the chosen option?
4. Is the decision reversible? What would reversal cost?
```

---

## Specification-First Approach

Before asking Claude to produce any PM artifact, give it a specification of what you want — not the artifact itself.

### Why This Works

Vague prompts produce mediocre first drafts that need heavy editing. A tight specification produces a first draft that's 80% done.

### Module Requirements Spec

```
Produce a requirements list for the [module name] module.

Inputs:
- Interview notes: [path]
- Existing related modules: [paths]
- Constraints already decided: [list or ADR references]

Output format: Use templates/requirements-template.md exactly.
ID format: [MODULE]-F-NNN for functional, [MODULE]-NF-NNN for non-functional.
MoSCoW: assign to every requirement based on interview data.

Do NOT include:
- Requirements that duplicate anything in [existing modules]
- Requirements that are out of scope per [constraint source]

Verify before finishing:
- All IDs are unique
- Every requirement is a need, not a solution (see guides/requirements-gathering.md)
- Non-functional requirements section is not empty
```

### Prototype Spec

```
Build a prototype for the [feature] layout at prototypes/[name]/index.html.

Show:
- [Layout element 1, e.g., "A sidebar with nav links"]
- [Layout element 2, e.g., "A main content area with card grid"]
- [Layout element 3, e.g., "A top header with search"]

Do NOT include:
- JavaScript (static HTML/CSS only)
- External dependencies or CDN links
- Pixel-perfect styling — rough layout is sufficient

Colors: [hex or "use the palette in prototypes/base.css"]
Purpose: stakeholder review, not production
```

### Stakeholder Needs Spec

```
Synthesize stakeholder needs from [path to interview notes].

Output: a structured list of needs grouped by persona.
For each need:
- State the need (not the solution)
- Note which stakeholder expressed it
- Flag if multiple stakeholders share the need (higher priority signal)

Do NOT interpret needs as requirements yet.
Do NOT suggest solutions.
This is synthesis only — a precursor to requirements gathering.
```

---

## Reduce Ambiguity to Zero

Ambiguity in prompts produces ambiguity in outputs. Every round-trip to clarify is wasted time.

### Vague vs Specific: PM Examples

**Bad:**
```
Define the user feature requirements.
```

**Good:**
```
Produce a requirements list for the user profile feature.
- Source: research/user-interviews-2026-03.md (sections 2 and 4 only)
- Template: templates/requirements-template.md
- ID prefix: PROFILE
- Exclude: notification preferences (covered in modules/notifications/requirements.md)
- Include non-functional: performance targets from PROJECT-SPEC.md section 3
- Output path: modules/profile/requirements.md
```

---

**Bad:**
```
Update the PRD.
```

**Good:**
```
Update modules/auth/prd.md section 4 (Acceptance Criteria) to reflect the decision in
decisions/ADR-005-otp-flow.md. Specifically:
- Add acceptance criterion for OTP expiry (5-minute window per ADR-005)
- Add acceptance criterion for retry limit (3 attempts per ADR-005)
- Do not modify any other section
```

---

**Bad:**
```
Write an ADR for the data storage decision.
```

**Good:**
```
Write an ADR at decisions/ADR-007-local-cache-strategy.md.

Decision: use SQLite for local cache (not AsyncStorage).
Drivers: performance on large lists (see research/cache-benchmarks.md), existing team expertise.
Alternatives considered: AsyncStorage, MMKV, no cache.
Consequences: adds SQLite dependency, requires migration strategy.

Use templates/adr-template.md. Status: Proposed.
```

---

## Verification Challenge Templates

Use these after producing an artifact to verify it before moving on.

### Requirements Completeness Challenge

```
Check modules/[name]/requirements.md for completeness.
Verify:
1. Every requirement has a unique ID in the correct format
2. Every requirement has a MoSCoW priority
3. Functional requirements section is not empty
4. Non-functional requirements section is not empty
5. No requirement is a solution disguised as a need
6. No requirement duplicates content in [list other modules]

Report: pass/fail for each check. For failures, point to the specific line.
```

### Cross-Reference Verification

```
Check all document links in [path].
For each link (file paths, section references, ADR citations):
- Does the target file exist?
- Does the referenced section exist within that file?
- Is the ADR number correct?

Report broken links only. For each: state the link text and what's missing.
```

### Stakeholder Coverage Challenge

```
Review [prd path] against the stakeholder list in [interviews path].
For each persona identified in the interviews:
- Is there at least one user story or requirement addressing their primary need?
- Is the persona mentioned in the PRD?

Report any persona whose needs are absent or underrepresented.
```

---

## The "Elegant Solution" Pattern

In PM, the best requirements are the simplest ones that cover the actual need. More requirements is not better.

**Prompt:**
```
Review this requirements list. For each requirement, ask: is this the simplest statement of the
need? Could two simpler requirements replace it, or could it replace two redundant ones?

Goal: a minimal list where every requirement is load-bearing. No fluff, no overlap.
```

**For PRDs:**
```
Review this PRD for minimal viable scope. What is the smallest set of requirements that delivers
the stated objective? Flag anything that could be deferred to Phase 2 without compromising
the core value.
```

---

## Prompts for Different Phases

### Exploration (Research Phase)

```
Read [source files]. Synthesize the key themes relevant to [topic].
Do not produce requirements or recommendations yet.
Output: bullet list of themes, each with a supporting quote or data point from the source.
```

```
Compare [module A] and [module B] for overlapping concerns.
List: shared concepts, potential conflicts, and gaps neither module addresses.
```

### Planning (Epic Creation)

```
Create a plan for [objective]. Use the 1-Shot Plan Template from guides/planning-strategy.md.
Include: execution table with model routing, artifacts to produce, verification criteria.
Do not start execution — plan only.
```

### Execution (Artifact Creation)

```
Execute step [N] from the plan at .claude/epics/[epic].md.
Produce exactly the artifacts listed. No additional scope.
Verify against the criteria in the plan before finishing.
```

### Review (Completeness Check)

```
Review [artifact] using the PM review checklist in [template path].
Report pass/fail for each checklist item.
Do not fix issues — report only. Fixes happen in a new session.
```

---

## Anti-Patterns

**Vague goals** — "Improve the PRD" gives Claude nowhere to go. State exactly what to improve and why.

**Asking for everything at once** — "Write the requirements, PRD, and ADR" produces mediocre versions of all three. Sequence them so each builds on the last.

**No context** — Claude doesn't know your project unless you point to the relevant files. Always cite the source documents.

**Over-specifying format** — If you have a template, reference it. Don't paste the entire template into the prompt.

**Ignoring existing docs** — Always tell Claude what's already been decided (ADRs) and what already exists (other modules) to prevent duplication.

**Not stating what's out of scope** — Silence on scope boundaries invites scope creep. Explicit exclusions are as important as inclusions.

---

## Quick Reference: Prompt Patterns by PM Use Case

| Use Case | Pattern |
|----------|---------|
| Quick task (update one section) | Direct: state the file, section, change, and verify condition |
| New module (from scratch) | Specification-first: full spec with inputs, output format, exclusions |
| Research synthesis | Exploration prompt: source files, topic, output format (no recommendations yet) |
| PRD review | Challenge mode: use PRD Review Template above |
| Requirements review | Completeness challenge: use Requirements Completeness Challenge above |
| Decision documentation | ADR spec: decision, drivers, alternatives, consequences, template reference |
| Cross-reference check | Cross-Reference Verification template above |
| Planning | 1-Shot Plan Template from guides/planning-strategy.md |
| Prototype | Prototype Spec with layout elements, exclusions, purpose |

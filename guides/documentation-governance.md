# Documentation Governance Guide

Deep-dive guide for keeping project documentation accurate, lean, and trustworthy. Load this when organizing docs, auditing cross-references, or setting up new documentation areas.

---

## Source of Truth Principle

If content exists in two places, one of them is wrong.

**The rule:** Every piece of information has exactly one canonical location. All other locations either link to it or do not mention it.

**Why it matters:** Duplicate content diverges. One copy gets updated; the other doesn't. By the time anyone notices, both are partially right and both are partially wrong.

**How to apply it:**
- When you're about to write something, ask: "Does this already exist somewhere?"
- If yes: link to it, don't copy it
- If the existing location is wrong: update it there, not here
- If you must summarize a long doc: write a brief summary with a link, not a partial copy

---

## Source of Truth Matrix

| Topic | Source of Truth | Everything Else |
|-------|----------------|-----------------|
| Product requirements | `modules/[name]/prd.md` | Per-module PRDs with MoSCoW prioritization |
| Technical specs | `modules/[name]/spec.md` | Per-module specifications |
| Architecture decisions | `docs/decisions/NNN-*.md` | PRDs cite decision numbers; never inline the decision |
| Current tasks and priorities | `NEXT.md` | Single backlog location; never duplicate |
| Patterns learned | `lessons.md` | Top-30 curated summary |
| Solutions (detailed) | `docs/solutions/` | Compound knowledge base |
| Research findings | `docs/research/` | Time-boxed research notes |

**Adding to this matrix:** When a new category of content appears, decide its source of truth before writing anything. Add it here.

---

## Freshness Rules

Stale docs are worse than no docs. When to update what:

| Trigger | Required Update | Timing |
|---------|-----------------|--------|
| New requirement added | `modules/[name]/prd.md` | Same session |
| PRD section changed | `modules/[name]/prd.md` | Same session |
| Decision made | New `docs/decisions/NNN-*.md` | Same session |
| Task completed | Remove from `NEXT.md` | Same session |
| New module created | `modules/[name]/README.md` + stubs | Same session |
| Research completed | Move note to `docs/research/` | Same session |
| Non-trivial problem solved | Run `/compound` | Same session |
| Sprint or milestone changes | `NEXT.md` header | Same session |

**"Same session" is strict.** If you add a requirement during a planning session, update the requirements file in that same session. Don't defer to a "cleanup session" — cleanup sessions don't happen.

**Examples of freshness failures:**
- NEXT.md lists a task that was completed two sessions ago
- A PRD references an ADR that was superseded without updating the PRD
- A requirements file has a requirement that was cut from scope but never removed
- Research notes sitting in a scratch file that never made it to `research/`

---

## Cross-Reference Standards

### How to Link Between Documents

**Always use paths relative to the repo root**, not relative to the current file. This makes links predictable regardless of where you're reading from.

```
# Good
See [Auth PRD](modules/auth/prd.md) for context.
This decision is documented in [003-auth-approach](docs/decisions/003-auth-approach.md).

# Bad (relative path — breaks if file moves)
See [Auth PRD](../auth/prd.md)
```

**When referencing a specific section:**
```
See the [Acceptance Criteria](modules/auth/prd.md#acceptance-criteria) in the Auth PRD.
```

**When referencing an ADR in a requirements file:**
```
AUTH-C-001 [Must] — Must use the existing identity provider (no new auth service)
  Source: docs/decisions/002-identity-provider.md
```

### Validation Rules

A cross-reference is valid only if:
1. The target file exists
2. If a section is referenced, that section header exists in the target file
3. The ADR number matches the file's actual number

**Broken cross-references are documentation bugs.** They erode trust in all the docs.

---

## Module Isolation

Each module's documentation should be readable without loading other modules.

**What this means in practice:**
- When working on `modules/auth/`, read `modules/auth/` files and any ADRs cited there
- Do not read all modules to understand one module
- If Module A depends on Module B, that dependency is stated explicitly in Module A's requirements (not implied by reading both)

**Why:** Loading 10 module PRDs to answer a question about one module is expensive and error-prone. Isolated modules are faster to navigate and harder to get wrong.

**When cross-module reading is required:**
- Conflict detection between two modules (during requirements review)
- Tracing an ADR's impact across the system
- Auditing the module index

In these cases, the cross-module reading is the task — not incidental background loading.

---

## NEXT.md Management

NEXT.md is the single backlog location. It must stay lean.

### What belongs in NEXT.md:
- Current milestone or sprint header (1 line)
- Small inline tasks (2-5 words each, not paragraphs)
- Links to epic files for large work (never the epic contents)
- Clear "in progress" and "up next" sections

### What does not belong in NEXT.md:
- Completed tasks (remove them immediately)
- Task details that belong in an epic file
- Research notes or decisions
- Anything that duplicates content in a module file

### Archiving completed items:
When a task is done, delete it from NEXT.md. If you need a record of completed work, use git log — that's what it's for.

### Epic links:
```
## In Progress
- [Auth module requirements](/.claude/epics/auth-requirements.md) — drafting

## Up Next
- Define dashboard module scope
- Review notification requirements
```

The epic file contains the detail. NEXT.md contains the link.

---

## Decision Log Governance

### When to Create a New ADR

Create an ADR when:
- A technology, library, or tool is chosen over alternatives
- A design pattern is adopted for a module or system
- A scope boundary is formally established
- A requirement that was in scope is explicitly moved out of scope
- A prior decision is reversed or superseded

Do not create an ADR for:
- Trivial implementation details (which variable name to use)
- Decisions that are obvious given the constraints
- Things that are already captured in requirements

### Naming Convention

```
docs/decisions/NNN-short-description.md
```

- NNN is a 3-digit sequential number (001, 002, ... 042)
- short-description is kebab-case, 3-5 words
- Examples: `001-auth-provider.md`, `007-local-cache-strategy.md`

### Status Lifecycle

| Status | Meaning |
|--------|---------|
| Proposed | Under review, not yet decided |
| Accepted | Active decision, currently applied |
| Superseded | Replaced by a newer ADR (link to successor) |
| Deprecated | No longer applies but kept for history |

When superseding a decision, update the old file's status to "Superseded by NNN" and create the new decision file.

---

## Compound Knowledge Base

Lessons learned go in `lessons.md`. This is a curated top-30 summary of patterns that have been hard-won.

### What to capture:
- A pattern that caused a mistake when not followed
- A solution to a recurring problem that took time to find
- A gotcha in a tool, library, or process that isn't obvious from docs

### What not to capture:
- Things that are already obvious
- One-off problems unlikely to recur
- Anything already covered in a guide file

### Format:
```
## Lesson: [Short Title]
**Problem:** What went wrong or what was unclear.
**Solution:** What to do instead.
**When it applies:** The context where this matters.
```

Use `/compound` to capture a lesson after a non-trivial problem is solved. Don't defer — the context is freshest immediately after solving it.

---

## Document Lifecycle

| Stage | Description | Who Can Move Forward |
|-------|-------------|---------------------|
| Draft | Being written, not yet reviewed | Author |
| Review | Waiting for feedback from a second reader | Author sends to reviewer |
| Approved | Accepted as the current source of truth | Reviewer (or lead PM) |
| Archived | Superseded or out of scope; kept for history | Lead PM |

Mark stage in the document header:
```
**Status:** Draft | Review | Approved | Archived
**Last Updated:** 2026-03-26
```

---

## Quality Gates

The `check-docs.sh` hook (if configured) runs automatically on task completion. It verifies:
- No broken file references in changed documents
- NEXT.md was updated if tasks were completed
- New modules have at least a `README.md`

If the hook fails, fix the issue before closing the task. Don't bypass the gate.

---

## PM Health Checks

### Quick check (`/pm`)
~500 tokens. Runs at any time. Checks:
- NEXT.md is current and lean
- No obvious broken cross-references in recently changed files
- No completed tasks still listed as open

### Deep audit (`/pm deep`)
~5K tokens. Run weekly or before a milestone. Checks:
- Source of truth matrix: every topic has exactly one canonical location
- Freshness: no stale requirements, superseded ADRs without status updates, archived PRDs still linked as current
- Cross-references: all links in all docs resolve
- Module isolation: modules don't duplicate each other's requirements
- NEXT.md: no tasks older than 2 weeks without a status change

---

## Anti-Patterns

**Duplicate content** — The most common failure. Copying a requirement into a PRD instead of linking. Both copies drift. Fix: link, never copy.

**Stale docs** — A PRD that reflects decisions from 3 sprints ago. Fix: update in the same session as the decision.

**Broken cross-references** — A link to a file that was renamed or deleted. Fix: validate links when renaming or deleting files.

**Over-documentation** — Writing detailed guides for things that are already obvious from templates. Fix: if a template is self-explanatory, don't write a guide for it.

**Documentation debt** — Deferring doc updates to a "later session." Fix: treat doc updates as non-optional parts of each task (same session rule).

**Orphaned research notes** — Research done in a scratch file that never makes it to `research/`. Fix: always save research to the correct location before ending the session.

**ADR backfilling** — Writing ADRs for decisions that were made weeks ago. Fix: write ADRs in the same session as the decision. Backfilling always loses context.

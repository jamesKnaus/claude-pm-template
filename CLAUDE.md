# Project: [Project Name]

> [One-line project description]

**Current Milestone:** See NEXT.md for session status.

---

## Core Philosophy

1. **Decisions Are Traceable** — Every significant decision logged in `docs/decisions/` (ADR format)
2. **Requirements Are Living** — PRDs evolve with the project; stale docs are deleted or replaced
3. **Prototypes Are Disposable** — HTML/CSS mockups prove concepts, then get thrown away
4. **One Source of Truth** — If content exists in two places, the Source of Truth wins; delete the duplicate
5. **Ship Clarity Not Code** — PM artifacts are the product: PRDs, specs, decisions, prototypes

---

## Session Types

Three types. Never combine them.

**Plan Session** — "let's plan", "planning session", "figure out what to do"
- Goal: create or refine an Epic in `.claude/epics/[name].md`
- ZERO artifact changes outside `.claude/epics/` and `NEXT.md`
- ZERO create/edit in `modules/`, `docs/`, `prototypes/`, or `guides/`
- CAN do: read files, explore, discuss, ask questions
- End state: epic file saved + NEXT.md updated with link
- Self-check: "Did I touch modules/ or docs/?" If yes → violation

**Execute Session** — "do session N", "execute", "let's build"
- Read the epic brief first — it is self-contained
- Create PM artifacts (PRDs, specs, prototypes, decision records)
- Follow the brief; do not freelance or add scope
- End with /wrap-up — commit, update NEXT.md status, capture lessons

**Review Session** — "let's review", "check what we built"
- Verify completeness against the epic's acceptance criteria
- Report pass/fail per criterion
- Log issues — do not fix (that is a new execute session)

---

## Deep-Dive Guides (Load On Demand)

**Rule:** If a guide is >50 lines, it does NOT live in CLAUDE.md. It has its own file with a "When to Load" entry below.

| Guide | When to Load |
|-------|-------------|
| `guides/requirements-gathering.md` | When gathering or refining requirements |
| `guides/prototype-patterns.md` | When creating a prototype |
| `guides/documentation-governance.md` | When managing docs or running /pm |
| `guides/planning-strategy.md` | When creating a plan or epic |
| `guides/prompting-techniques.md` | When crafting complex prompts |
| `guides/troubleshooting.md` | When debugging issues |

To load: Read the specific guide file before working on that area.

---

## Documentation Governance

### Source of Truth

| Topic | Source of Truth | Notes |
|-------|----------------|-------|
| Product requirements | `modules/[name]/prd.md` | Per-module PRDs |
| Technical specs | `modules/[name]/spec.md` | Per-module specs |
| Current tasks | `NEXT.md` | Single backlog location |
| Decisions | `docs/decisions/` | ADR format |
| Patterns learned | `lessons.md` | Top-30 curated summary |
| Solutions (detailed) | `docs/solutions/` | Detailed problem/solution KB |

**Rule:** If content exists in two places, the Source of Truth wins. Delete the duplicate or replace it with a link.

### Freshness Rules

| Trigger | Required Update | When |
|---------|-----------------|------|
| New module created | `modules/[name]/README.md` | Same session |
| PRD approved | Remove draft status | Same session |
| Decision made | New ADR in `docs/decisions/` | Same session |
| Non-trivial problem solved | Run `/compound` | Same session |
| Sprint/milestone change | NEXT.md updated | Same session |

### Directory Conventions

| Directory | Purpose |
|-----------|---------|
| `modules/` | Per-module PM artifacts (PRD, spec, risks) |
| `docs/decisions/` | ADR-format decision records |
| `docs/solutions/` | Compound knowledge base |
| `docs/research/` | Time-boxed research (read-only after session) |
| `templates/` | Reusable document templates |
| `prototypes/` | HTML/CSS mockups |
| `guides/` | How-to documentation |

---

## Module Organization

Each module in `modules/[name]/` is self-contained:

```
modules/[name]/
  ├── README.md     # What this module is, current status
  ├── prd.md        # Product requirements (MoSCoW)
  ├── spec.md       # Technical specification
  └── risks.md      # Risk register
```

**Key rule:** Only read the module you are actively working on. Cross-module work is opt-in.

**Module README must include:**
- One-line description
- Current status (Draft / In Review / Approved / Shipped)
- Links to prd.md and spec.md
- Last updated date

---

## Prototype Rules

- HTML/CSS only — no JavaScript frameworks, no build tools
- Disposable — mockups prove concepts, then get replaced by real implementation
- Live in `prototypes/[name]/index.html`
- Keep a shared `prototypes/base.css` if needed, but no npm or bundler
- When a prototype ships, archive it in `prototypes/archive/` or delete it

---

## Tool Selection (CRITICAL for Token Efficiency)

**Direct tools vs sub-agents can be a 40x token difference.**

### Use DIRECT tools when you know exactly what to write:

| Task | Tool | Tokens |
|------|------|--------|
| Edit few lines (known content) | Edit | ~100-500 |
| Run simple command | Bash | ~100 |
| Git add/commit/push | Bash | ~100 |
| Read a specific file | Read | ~100 |

### Use SUB-AGENTS when exploration or reasoning is needed:

| Task | Model | Tokens |
|------|-------|--------|
| Explore docs, find patterns | Haiku | ~5-10k |
| Write new PRD/spec (multi-section) | Sonnet | ~15-25k |
| Create prototype HTML/CSS | Sonnet | ~10-20k |
| Strategy/architecture decisions | Main (Opus) | — |

### Decision Rule

```
Know exactly what to write/edit? → Direct Edit/Bash tool
Need to figure out what/where?   → Sub-agent
```

---

## Mandatory Sub-Agent Triggers

Use a sub-agent (not the main thread) when ALL of these are true:
- Writing >50 lines of new content
- Multiple files need creation or heavy modification
- Task is well-defined (not exploratory)

Model routing:
- **Haiku:** File searches, doc reads, summarizing, git ops
- **Sonnet:** Writing PRDs/specs, creating prototypes, multi-section edits
- **Main (Opus):** Strategy decisions, plan synthesis, user communication

---

## Efficiency Red Flags (self-check)

If you notice yourself doing any of these on the main thread, offload:
- Reading >5 files to understand a pattern → Haiku explore agent
- Writing a new PRD, spec, or prototype → Sonnet agent
- Searching for "where is X referenced" → Haiku agent
- Reviewing all modules for status → Haiku agent per module (parallel)

---

## Plan Output Requirements

Every plan MUST include an Execution Table:

| Step | Task | Model | Parallel? |
|------|------|-------|-----------|
| 1 | Read existing PRD + decisions | Haiku | With step 2 |
| 2 | Review module README for context | Haiku | With step 1 |
| 3 | Write updated prd.md | Sonnet | Sequential |
| 4 | Write spec.md | Sonnet | With step 5 |
| 5 | Write risks.md | Sonnet | With step 4 |
| 6 | Log decision ADR | Haiku | Sequential |

**Epic File Format (`.claude/epics/[name].md`):**
- Epic name + goal (1-2 sentences)
- Tasks with dependencies (what blocks what)
- Self-contained brief per task (execute session needs zero exploration)
- Execution table (model routing, parallelism)
- Acceptance criteria for the review session

---

## Definition of Done (Every Feature/Artifact)

An artifact is NOT complete until ALL of these are true:
1. **Artifacts complete** — PRD, spec, and risks exist as needed for the module
2. **Cross-references valid** — all links between docs resolve correctly
3. **NEXT.md updated** — completed items removed, new items added
4. **Decisions logged** — any significant decision has an ADR in `docs/decisions/`
5. **Module README current** — status reflects actual state (not draft if approved)

---

## Common Commands

```bash
# No build commands — this is a PM template
# Skills are the primary interface
```

### Available Skills

| Skill | Purpose |
|-------|---------|
| `/pm` | Quick daily health check (~500 tokens) |
| `/pm deep` | Comprehensive doc audit with scoring (~5K tokens) |
| `/prd [module]` | Create or review a module PRD |
| `/requirements` | Add/check requirements on existing PRDs |
| `/module` | List, create, or inspect modules |
| `/prototype [name]` | Create HTML/CSS mockup |
| `/decision-log` | Log a decision in ADR format |
| `/stakeholder-update` | Generate status report |
| `/compound` | Capture a solved problem to `docs/solutions/` |
| `/lessons` | View or add to lessons learned |
| `/wrap-up` | End-of-session commit + NEXT.md update |
| `/onboard` | Quick project context (~90 tokens) |
| `/status` | Show current tasks from NEXT.md |
| `/next` | Auto-continue from highest priority task |
| `/epic` | Scaffold a new epic file |
| `/research [topic]` | Deep exploration + web research |
| `/update-next` | Update NEXT.md with completed work |

Details for each skill live in `.claude/skills/[name]/SKILL.md`.

---

## Key Documents

| Document | Purpose | When to Load |
|----------|---------|--------------|
| `NEXT.md` | Current priorities and tasks | Check at session start |
| `lessons.md` | Patterns learned | When avoiding past mistakes |
| `modules/[name]/prd.md` | Module requirements | When working on that module |
| `modules/[name]/spec.md` | Module technical spec | When detailing implementation |
| `docs/decisions/` | Decision history | When making a new decision |
| `templates/prd-template.md` | PRD starter | When creating a new PRD |

---

## Naming Conventions

| Type | Convention | Example |
|------|-----------|---------|
| Module dirs | kebab-case | `user-management` |
| Decision files | NNN-kebab-case | `001-choose-auth-provider.md` |
| Prototype dirs | kebab-case | `dashboard-mockup` |
| Template files | kebab-case | `prd-template.md` |
| Guide files | kebab-case | `requirements-gathering.md` |
| Epic files | kebab-case | `.claude/epics/user-management.md` |

---

## Regression Prevention

When Claude makes a mistake, use the `#` command to add an instruction here.

### Current Preventions

- **Epics go to `.claude/epics/`, NEVER `~/.claude/plans/`:** The user-level directory is ephemeral — files vanish between sessions. Epic files go to `.claude/epics/` + NEXT.md link. Both in the same session. No exceptions.
- **Plan sessions produce ZERO artifact changes:** If the user started a plan session, do not touch `modules/`, `docs/`, `prototypes/`, or `guides/`. Epic file + NEXT.md only.

---

*Last updated: [date]*

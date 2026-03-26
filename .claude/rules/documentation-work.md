# Documentation Work Rules

## Cross-Reference Rules

- Every link in a document must point to a file that exists. Before adding a link, verify the target file is present.
- If you rename or move a file, search for all references to the old path and update them in the same session.
- Decision records (`docs/decisions/`) are immutable after creation. To supersede a decision, create a new ADR that references the old one.

## Freshness Rules

| Trigger | Required Update | When |
|---------|-----------------|------|
| New module created | `modules/[name]/README.md` with status "Draft" | Same session |
| PRD approved by stakeholder | Update status field in `modules/[name]/README.md` | Same session |
| Decision made | New ADR in `docs/decisions/` | Same session |
| Non-trivial problem solved | Run `/compound` | Same session |
| Milestone changed | Update `NEXT.md` header | Same session |
| Module shipped | Update module README status to "Shipped" | Same session |

## Source of Truth Priority

When content exists in two places, the Source of Truth wins:

| Topic | Source of Truth |
|-------|----------------|
| Product requirements | `modules/[name]/prd.md` |
| Current tasks | `NEXT.md` |
| Decisions | `docs/decisions/[NNN]-[name].md` |
| Patterns learned | `lessons.md` |
| Detailed solutions | `docs/solutions/` |

Delete duplicates. Do not keep "backup" copies in other locations.

## Module Isolation Rule

Only read the module you are actively working on. Do not scan all modules unless explicitly asked for cross-module analysis. Loading unnecessary modules wastes context and slows sessions.

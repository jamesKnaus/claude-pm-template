# Decision Log

This directory contains decision records for the project. Every significant decision — a scope call, a tool choice, a priority trade-off, a design direction — gets logged here in ADR format.

---

## Why ADRs

ADRs (Architecture/Any Decision Records) capture three things that are otherwise lost:
1. **What was decided** — the specific choice made
2. **Why it was decided** — the context, constraints, and reasoning at the time
3. **What was not chosen** — the alternatives considered and why they were rejected

Without this, future team members (or future you) waste time relitigating settled decisions.

---

## Naming Convention

Files are named: `NNN-kebab-case-title.md`

- `NNN` is a zero-padded sequence number: `001`, `002`, `003`
- The title is a short description of the decision in kebab-case
- Keep titles under 50 characters

Examples:
```
001-use-this-template.md
002-choose-primary-analytics-tool.md
003-defer-mobile-to-v2.md
```

---

## How to Create a New Decision

Run `/decision-log` in Claude Code. It will prompt you for:
- The decision title
- Status (Proposed / Accepted / Deprecated / Superseded)
- Context (what situation prompted this decision)
- Options considered
- Decision and rationale
- Consequences

Or copy `templates/decision-log-template.md` and fill in the fields manually.

---

## Decision Lifecycle

- **Proposed** — under discussion, not yet ratified
- **Accepted** — ratified and in effect
- **Deprecated** — no longer relevant but not actively reversed
- **Superseded** — replaced by a newer decision (link to the new ADR)

ADRs are immutable once Accepted. Do not edit the content to reflect new thinking — create a new ADR that supersedes it. This preserves the historical record.

---

## Template

See `templates/decision-log-template.md`.

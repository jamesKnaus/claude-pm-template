# Modules

Each subdirectory is a self-contained product module — a feature area, capability, or product surface. Modules are the primary unit of PM work in this template.

---

## What Is a Module

A module represents a bounded area of product scope. Examples:
- `user-onboarding` — the end-to-end flow for new users signing up
- `notification-system` — how and when users receive alerts
- `admin-dashboard` — internal tooling for support and operations
- `pricing` — pricing model, tiers, and billing logic

Modules are not epics (which are multi-session work plans). A module is the permanent home for a feature's PM artifacts. An epic is a temporary plan for getting work done.

---

## Loading Rule

**Only read the module you are actively working on.**

Do not scan all modules unless explicitly asked for cross-module analysis. Each module is self-contained by design. Loading modules you are not working on wastes context.

---

## Module Structure

```
modules/[name]/
  ├── README.md     # What this module is, current status, links
  ├── prd.md        # Product requirements (MoSCoW prioritization)
  ├── spec.md       # Technical or functional specification
  └── risks.md      # Risk register (likelihood, impact, mitigation)
```

Not all files are required at creation. A new module typically starts with just `README.md` and grows `prd.md` first.

---

## Module README Requirements

Every module `README.md` must include:

- **One-line description** — what this module does
- **Status** — one of: Draft / In Review / Approved / In Development / Shipped
- **Links** — to `prd.md`, `spec.md`, and `risks.md` if they exist
- **Last updated** — date of the most recent change

---

## How to Create a Module

Run `/module create [name]` in Claude Code. It scaffolds the directory structure and populates stubs from the templates in `templates/`.

Naming convention: `kebab-case`. Examples: `user-onboarding`, `billing`, `search`.

---

## Module Status Definitions

| Status | Meaning |
|--------|---------|
| Draft | PRD in progress, not reviewed by stakeholders |
| In Review | PRD shared with stakeholders, awaiting feedback |
| Approved | Requirements signed off, ready for engineering handoff |
| In Development | Engineering is actively building this |
| Shipped | Feature is live in production |

Update the status in `README.md` whenever it changes — same session.

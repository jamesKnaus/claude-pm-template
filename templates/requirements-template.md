---
module: [module-name]
status: draft | review | approved
last-updated: YYYY-MM-DD
author: [name]
---

# Requirements: [Module Name]

## Overview
[Brief description of the module and the scope of these requirements]

**Related PRD:** `docs/prd/[module-name]-prd.md`

---

## Functional Requirements

| ID | Description | Priority | Source | Acceptance Criteria | Status |
|----|-------------|----------|--------|-------------------|--------|
| [MODULE]-F-001 | [Requirement description] | Must Have | PRD M-001 | [How to verify this works] | draft |
| [MODULE]-F-002 | [Requirement description] | Should Have | PRD S-001 | [How to verify this works] | draft |
| [MODULE]-F-003 | [Requirement description] | Could Have | Stakeholder | [How to verify this works] | draft |

### ID Format
- `[MODULE]` — module abbreviation (e.g., AUTH, DASH, NOTIF)
- `F` — functional requirement
- `NNN` — three-digit sequence number

### Priority Values (MoSCoW)
- **Must Have** — required for launch; failure = product fails
- **Should Have** — important; include if possible
- **Could Have** — nice to have; include if time allows
- **Won't Have** — explicitly deferred to a future release

### Status Values
- **draft** — written, not yet reviewed
- **approved** — reviewed and accepted by stakeholders
- **implemented** — code is written
- **verified** — acceptance criteria confirmed via testing

---

## Non-Functional Requirements

| ID | Description | Priority | Acceptance Criteria | Status |
|----|-------------|----------|-------------------|--------|
| [MODULE]-NF-001 | Performance: [e.g., page loads in <2s at P95] | Must Have | [Measurement method] | draft |
| [MODULE]-NF-002 | Availability: [e.g., 99.9% uptime] | Must Have | [Measurement method] | draft |
| [MODULE]-NF-003 | Security: [e.g., all endpoints require auth] | Must Have | [Audit method] | draft |
| [MODULE]-NF-004 | Accessibility: [e.g., WCAG 2.1 AA compliant] | Should Have | [Audit method] | draft |
| [MODULE]-NF-005 | Scalability: [e.g., supports N concurrent users] | Should Have | [Load test method] | draft |

---

## Constraints
[Hard limits that cannot be changed — technical, legal, or business]

- **Technical:** [e.g., must use existing auth system]
- **Legal/Compliance:** [e.g., must comply with HIPAA / GDPR]
- **Business:** [e.g., must launch before Q3 deadline]
- **Resource:** [e.g., two-engineer team, 6-week timeline]

---

## Assumptions
[Things assumed to be true; if wrong, requirements may change]

- [Assumption 1 — e.g., users have reliable internet connectivity]
- [Assumption 2 — e.g., third-party API will remain available]
- [Assumption 3]

---

## Traceability Matrix

Links requirements back to PRD items to ensure full coverage.

| Requirement ID | PRD Item | User Story | Test Case |
|----------------|----------|-----------|-----------|
| [MODULE]-F-001 | M-001 | [Persona] Story 1 | TC-001 |
| [MODULE]-F-002 | S-001 | [Persona] Story 2 | TC-002 |
| [MODULE]-NF-001 | M-002 | N/A | TC-010 |

### Coverage Check
- [ ] Every PRD Must Have maps to at least one requirement
- [ ] Every requirement maps to at least one acceptance criterion
- [ ] Every acceptance criterion maps to a test case (or is flagged for manual verification)

---

## Open Questions
- [ ] [Question 1 — who owns answering this, by when]
- [ ] [Question 2]

---

## Change Log
| Date | Author | Change |
|------|--------|--------|
| YYYY-MM-DD | [Name] | Initial draft |

---
*Created from `templates/requirements-template.md`*

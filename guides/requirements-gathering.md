# Requirements Gathering Guide

Deep-dive guide for PM requirements work. Load this when gathering, writing, or reviewing requirements for any module.

---

## MoSCoW Prioritization

Every requirement must have a priority. MoSCoW forces the conversation about what's actually essential.

| Priority | Meaning | Test |
|----------|---------|------|
| **Must Have** | Non-negotiable. Without this, the module fails. | "Would the product launch without this?" If no — Must Have. |
| **Should Have** | Important but not critical. Workarounds exist. | "Would a missing workaround be painful but acceptable?" If yes — Should Have. |
| **Could Have** | Nice to have. Low impact if absent. | "Would most users notice or care if this was missing at launch?" If no — Could Have. |
| **Won't Have** | Explicitly out of scope for this release. | "Are we agreeing not to do this now?" If yes — document it here. |

### Common MoSCoW Mistakes

- **Everything is "Must Have"** — If more than 40% of requirements are Must Have, the scope is unmanaged. Push back.
- **Won't Have left empty** — Explicit exclusions prevent scope creep. If you know what's out of scope, write it down.
- **Priority assigned without justification** — Priority should trace to a stakeholder need or business constraint, not gut feel.
- **Should Have treated as optional** — Should Have items should ship unless there's a strong reason not to. They're not backlog items.

---

## Stakeholder Interview Guide

### Before the Interview

- Review any existing research, old PRDs, or prior decisions about this area
- Prepare open-ended questions focused on problems and goals, not solutions
- Know who the stakeholder represents (end user, business, technical constraint)

### Template Questions

**Goals and context:**
- "What are you trying to accomplish with this feature?"
- "What does success look like to you 6 months after launch?"
- "What's the biggest pain point you have today with [current process]?"

**Needs (not solutions):**
- "Walk me through how you'd use this in a typical day."
- "What would make this not worth using for you?"
- "What do you need that you're not getting today?"

**Priorities:**
- "If you could only have one thing from this list, what would it be?"
- "What would you cut if we ran out of time?"

**Constraints:**
- "Are there any hard requirements from compliance, legal, or technical constraints?"
- "Are there deadlines or dependencies we need to work around?"

### Capturing Needs vs Solutions

Stakeholders often express needs as solutions: "I need a dropdown menu" instead of "I need to filter by category."

**How to convert:**
- When you hear a solution, ask "Why do you need that?" or "What would that let you do?"
- Document the underlying need, not the solution
- Note the solution as a constraint or preferred approach (not a requirement)

**Example:**
- Stakeholder says: "I need an export to Excel button"
- Underlying need: "I need to share data with colleagues who don't have system access"
- Requirement: "Users can export data in a format compatible with common spreadsheet applications"
- Note: stakeholder preference for Excel format captured separately

---

## Requirement Types

Every module's requirements list should address all four types.

### Functional Requirements (F)
What the system does. User-visible behaviors and capabilities.

**Examples:**
- `AUTH-F-001 [Must]` — Users can log in using a phone number and OTP
- `DASH-F-003 [Should]` — Users can filter the dashboard by date range
- `PROFILE-F-007 [Could]` — Users can upload a profile photo

**Signs of a good functional requirement:**
- Starts with "Users can..." or "The system shall..."
- Describes an observable behavior
- Is testable: you can write a test case for it

### Non-Functional Requirements (NF)
How well the system does it. Quality attributes.

**Examples:**
- `AUTH-NF-001 [Must]` — OTP delivery completes within 10 seconds under normal conditions
- `DASH-NF-002 [Must]` — Dashboard loads in under 3 seconds on a 4G connection
- `PROFILE-NF-004 [Should]` — Profile updates are durable (not lost on crash)

**Common non-functional categories:**
- Performance (speed, throughput, latency)
- Reliability (uptime, error recovery)
- Security (data protection, access control)
- Usability (accessibility, learnability)
- Scalability (load, data volume)

**Warning:** Non-functional requirements are the most commonly skipped. An empty NF section is a red flag.

### Constraints
Fixed conditions the solution must work within. Not negotiable.

**Examples:**
- "Must work on iOS 15 and above"
- "Must not store PII outside the EU"
- "Must use the existing authentication service (cannot replace)"

Constraints come from legal, technical, or organizational sources. They should be referenced to their source (ADR, legal memo, architecture decision).

### Assumptions
Conditions believed to be true, which if false would change the requirements.

**Examples:**
- "Assumes users have a smartphone with internet access"
- "Assumes the data volume will not exceed 10,000 records per user"
- "Assumes the existing API contract remains stable"

Assumptions must be validated. An unvalidated assumption is a hidden risk.

---

## Requirement ID Format

```
[MODULE]-[TYPE]-[NNN]
```

| Part | Values | Example |
|------|--------|---------|
| MODULE | Short uppercase abbreviation | AUTH, DASH, PROFILE, NOTIF |
| TYPE | F (functional), NF (non-functional), C (constraint), A (assumption) | F, NF, C, A |
| NNN | 3-digit sequential number, starting at 001 | 001, 002, 015 |

**Examples:**
- `AUTH-F-001` — Authentication module, functional requirement 1
- `DASH-NF-003` — Dashboard module, non-functional requirement 3
- `PROFILE-C-001` — Profile module, constraint 1
- `NOTIF-A-002` — Notifications module, assumption 2

**Rules:**
- IDs are unique within the project (not just within a module)
- Never reuse an ID once assigned, even if the requirement is deleted (mark it as Removed)
- Gaps in numbering are fine — sequential assignment per session is sufficient

---

## Traceability

Each requirement should link to:
1. **A stakeholder need** — which interview, persona, or business goal drove this
2. **A PRD item** — if a PRD exists, the requirement should map to a PRD user story or feature
3. **A module** — which module owns this requirement

Traceability is how you answer "why does this requirement exist?" during review or when scope is challenged.

**Minimal traceability format (in the requirements file):**
```
AUTH-F-001 [Must] — Users can log in using a phone number and OTP
  Source: research/user-interviews-2026-03.md, Persona: New User
  PRD: modules/auth/prd.md section 3.1
```

---

## Common Pitfalls

**Solution-first thinking** — Writing "The system shall display a modal dialog" instead of "Users shall be notified when..." Test: can you ask "why?" and get a need? If yes, rewrite as the need.

**Missing non-functional requirements** — Functional is easy to see. Non-functional is easy to skip. Review every module: is there a performance, reliability, and security requirement?

**Scope creep** — During interviews, stakeholders add requirements that belong to other modules or future phases. Capture them with a note: "Out of scope — logged as NEXT.md item for Phase 2."

**Unvalidated assumptions** — Assumptions that turn out to be false late in development are expensive. Mark critical assumptions for explicit validation before the module enters implementation.

**Conflicting requirements** — Two requirements in the same module that cannot both be true. Example: "The system shall cache all data locally" and "The system shall never store PII on device." Detect this before the module is implemented.

---

## Requirements Review Checklist

Before a requirements document is approved, verify:

**Completeness:**
- [ ] Functional requirements section is not empty
- [ ] Non-functional requirements section is not empty
- [ ] Constraints section is present (even if empty with a note)
- [ ] Assumptions section is present
- [ ] All requirements have IDs in the correct format
- [ ] All requirements have MoSCoW priority
- [ ] No TBDs or placeholders remain

**Consistency:**
- [ ] IDs are unique across the entire project (not just this module)
- [ ] The same term is used for the same concept throughout
- [ ] No requirement contradicts another in this module

**Feasibility:**
- [ ] No requirement contradicts a known technical constraint
- [ ] Non-functional targets are realistic (not aspirational without basis)

**Testability:**
- [ ] Every functional requirement could have a test case written for it
- [ ] Non-functional requirements have measurable targets (not "fast" but "under 3 seconds")

---

## Conflict Detection

Conflicting requirements across modules are common and expensive to find late. Check for:

1. **Shared data conflicts** — Module A says "delete user data on logout," Module B says "cache user preferences locally across sessions"
2. **Performance conflicts** — Module A requires real-time sync, Module B says "minimize network usage"
3. **UI conflicts** — Module A requires a persistent sidebar, Module B requires full-screen mode

**How to detect:** Read the Must Have requirements from all modules side by side. Look for direct contradictions. When found, create an ADR to document the resolution.

---

## Templates Reference

- Requirements list format: `templates/requirements-template.md`
- Feature PRD (which requirements feed into): `templates/prd-template.md`
- ADR (for decisions made during requirements work): `templates/adr-template.md`

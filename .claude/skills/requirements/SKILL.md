---
name: requirements
description: Capture and track requirements with traceability
version: 1.0.0
tags: [requirements, traceability]
examples:
  - trigger: /requirements add [module-name]
    description: Add new requirements to a module's PRD
  - trigger: /requirements check [module-name]
    description: Check requirements consistency and conflicts
---

## Overview

Add new requirements to an existing PRD, or check requirements across modules for consistency, conflicts, and completeness.

---

## Add Mode (`/requirements add [module-name]`)

1. Read `modules/[module-name]/prd.md` — fail with clear error if it does not exist (suggest `/prd [module-name]` to create it first).
2. Find the highest existing requirement ID for each MoSCoW category to determine the next sequence number.
3. Ask the user:
   - What requirement to add?
   - Which MoSCoW priority: Must Have, Should Have, Could Have, or Won't Have?
   - Acceptance criteria (at least one required)?
   - User story (optional)?
   - Dependencies on existing requirements or modules?
4. Assign the next available ID in the correct category sequence.
5. Append the new requirement to the appropriate MoSCoW section in the PRD.
6. Update the "Last updated" date at the top of the PRD.
7. Report: "Added [ID]: [description]"

Rules for IDs:
- Never reuse a retired or deleted ID — always increment forward.
- If a requirement was removed, its ID is retired. Add a note if needed.

---

## Check Mode (`/requirements check [module-name]`)

1. Read `modules/[module-name]/prd.md`.
2. Run the following checks:

   **Consistency checks:**
   - Duplicate IDs within the module? (Error)
   - Requirements referencing other modules — do those modules and their PRDs exist? (Warning)
   - Circular dependencies? (Error)

   **Completeness checks:**
   - Every Must Have has at least one acceptance criterion? (Error if missing)
   - Every Should Have has at least one acceptance criterion? (Warning if missing)
   - Open questions section — any unresolved questions? (Warning)

   **Conflict checks:**
   - Any requirement explicitly contradicts another in the same PRD? (Flag for human review — do not auto-resolve)
   - Any "Won't Have" that conflicts with a "Must Have"? (Error)

3. Output a structured report:
   ```
   Requirements Check: [module-name]
   Total requirements: X (M: X, S: X, C: X, W: X)

   Errors (must fix):
   - [ID]: [description of issue]

   Warnings (should fix):
   - [ID]: [description of issue]

   Info:
   - [observation]

   Overall status: PASS / FAIL / WARN
   ```

---

## Cross-Module Check (`/requirements check --all`)

1. Scan all `modules/*/prd.md` files.
2. Use a Haiku sub-agent to extract all requirements and their dependencies.
3. Build a dependency graph — flag:
   - Orphaned requirements (no PRD parent module)
   - Requirements depending on modules that do not have PRDs yet
   - Inter-module conflicts (same feature claimed by two modules)
4. Report summary table across all modules.

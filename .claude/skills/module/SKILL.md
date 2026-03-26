---
name: module
description: List, create, and assess project modules
version: 1.0.0
tags: [modules, project-structure]
examples:
  - trigger: /module
    description: List all modules with completeness status
  - trigger: /module create [name]
    description: Scaffold a new module directory
  - trigger: /module [name]
    description: Show detailed status of a specific module
---

## Overview

Manage project modules. Modules live in `modules/[name]/` and contain a README, PRD, spec, and risks file.

Key rule: Only read the specified module — do NOT load all modules into context when working on one.

---

## List Mode (`/module`)

1. Glob `modules/*/` to get all module directories.
2. For each module, check existence (not content) of: `README.md`, `prd.md`, `spec.md`, `risks.md`.
3. Read only the status line from each `README.md` (first 5 lines — look for "Status:" field).
4. Output a table:

   ```
   Module         PRD   Spec  Risks  Status
   ──────────────────────────────────────────
   auth            ✓     ✓     ✗      In Progress
   dashboard       ✓     ✗     ✗      Planning
   reporting       ✗     ✗     ✗      Not Started
   ```

5. Summary line: "X modules total. Y complete. Z missing PRDs."

---

## Create Mode (`/module create [name]`)

1. Validate the name: lowercase, kebab-case, no spaces. Reject if invalid.
2. Check if `modules/[name]/` already exists — abort with message if so.
3. Read `templates/module-readme-template.md` if it exists; otherwise use a built-in stub.
4. Create the following files:
   - `modules/[name]/README.md` — populated from template with module name and "Status: Planning"
   - `modules/[name]/prd.md` — stub with header only: "# [name] PRD\n\n_Not started. Run `/prd [name]` to create._"
   - `modules/[name]/spec.md` — stub: "# [name] Technical Spec\n\n_Not started._"
   - `modules/[name]/risks.md` — stub: "# [name] Risks\n\n_Not started._"
5. Update `NEXT.md` — add a task: "[ ] Complete PRD for [name] module"
6. Confirm: "Created modules/[name]/ with 4 files. Run `/prd [name]` to build out the PRD."

---

## Detail Mode (`/module [name]`)

1. Check that `modules/[name]/` exists — fail with clear error if not (suggest `/module create [name]`).
2. Read `modules/[name]/README.md` (full content).
3. Check existence (not full content) of prd.md, spec.md, risks.md.
4. Run `git log --oneline -5 -- modules/[name]/` to show recent changes.
5. Output:
   - Module name and status
   - Description (from README)
   - Artifacts: which files exist, which are stubs
   - Last 5 git changes
   - Next suggested action (e.g., "PRD is missing — run `/prd [name]`")

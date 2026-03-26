---
name: prd
description: Create and manage Product Requirements Documents
version: 1.0.0
tags: [requirements, prd, product-management]
examples:
  - trigger: /prd [module-name]
    description: Create or edit a PRD for the named module
  - trigger: /prd review [module-name]
    description: Review an existing PRD for completeness
---

## Overview

Create or manage Product Requirements Documents (PRDs) for project modules. PRDs use MoSCoW prioritization and structured requirement IDs.

---

## Create Mode (`/prd [module-name]`)

Token budget: ~2–5K (interactive; may use Sonnet for initial draft generation).

1. Check if `modules/[module-name]/prd.md` exists.
   - If it exists, offer to edit or review instead.
2. If not, read `templates/prd-template.md` for the base structure.
3. Create `modules/[module-name]/` directory if it does not exist, along with a `README.md` stub.
4. Interactive prompts — ask the user for:
   - Overview: What is this module? One paragraph.
   - Problem statement: What problem does it solve?
   - Goals: What does success look like?
   - Non-goals: What is explicitly out of scope?
   - Requirements: Walk through Must Have, Should Have, Could Have, Won't Have (MoSCoW)
5. Assign requirement IDs in format:
   - Must Have: `[MODULE]-M-001`, `[MODULE]-M-002`, ...
   - Should Have: `[MODULE]-S-001`, ...
   - Could Have: `[MODULE]-C-001`, ...
   - Won't Have: `[MODULE]-W-001`, ...
   - MODULE = uppercase module name, e.g., `AUTH`, `DASH`, `REPORT`
6. For each requirement, capture:
   - Description
   - Acceptance criteria (at least one)
   - User story (optional but encouraged)
   - Dependencies on other requirements or modules
7. Write completed PRD to `modules/[module-name]/prd.md`.
8. Update module README.md with PRD status.

---

## Review Mode (`/prd review [module-name]`)

1. Read `modules/[module-name]/prd.md`.
2. Check completeness:
   - Are all four MoSCoW categories present?
   - Does every requirement have at least one acceptance criterion?
   - Are user stories present for Must Have and Should Have items?
   - Are dependencies listed?
   - Are open questions addressed or tracked?
   - Is the problem statement clear and specific?
3. Score completeness 0–100:
   - Each missing section: -15 points
   - Each requirement missing acceptance criteria: -5 points per requirement
   - Missing user stories for Must Haves: -10 points
4. Output: Score, checklist of what's present/missing, top 3 improvement suggestions.

---

## Rules

- Never invent requirements — only capture what the user provides.
- Requirement IDs must be unique within a module. If editing, check existing IDs before assigning new ones.
- PRDs are living documents — note the "Last updated" date at the top of the file.

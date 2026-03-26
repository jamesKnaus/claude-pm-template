# Setup Guide

Step-by-step instructions for customizing this template for your project.

---

## Step 1: Clone and Remove Template History

```bash
git clone https://github.com/your-org/claude-pm-template.git my-project
cd my-project

# Remove template git history to start fresh
rm -rf .git
git init
git add .
git commit -m "init: bootstrap from claude-pm-template"
```

If you're using GitHub, create a new repo and push:

```bash
git remote add origin https://github.com/your-org/my-project.git
git push -u origin main
```

---

## Step 2: Customize CLAUDE.md

Open `CLAUDE.md` and update these sections:

**Header (required):**
```markdown
# Project: [Your Project Name]

> [One-line description of what this product does and for whom]

**Current Milestone:** [Your milestone name] — See NEXT.md for session status.
```

**Add project-specific rules** at the bottom of CLAUDE.md under `## Regression Prevention`. Examples:
```markdown
- **Never mark a PRD "Approved" without stakeholder sign-off:** Draft status must stay
  until explicitly approved in a recorded meeting or async thread.
- **Competitor research lives in docs/research/ only:** Do not duplicate competitor notes
  into module PRDs.
```

**Update the milestone** in NEXT.md to match your first real milestone.

---

## Step 3: Create Your First Module

In Claude Code, run:
```
/module create [name]
```

This scaffolds:
```
modules/[name]/
  ├── README.md     # Module overview and status
  ├── prd.md        # Product requirements (from template)
  ├── spec.md       # Technical/functional spec (from template)
  └── risks.md      # Risk register (from template)
```

Or create it manually: make a `modules/[name]/` directory with `README.md`, `prd.md`, `spec.md`, and `risks.md` files. See `modules/README.md` for the expected structure.

---

## Step 4: Set Up Your Decision Log

Run `/decision-log` in Claude Code to create your first decision record. This starts the `docs/decisions/` log with a `001-` prefix.

Good candidates for early decisions:
- Which tool/platform you chose (and why you didn't choose alternatives)
- Any scope decisions ("we decided not to include X in v1")
- Stakeholder agreements on priorities

See `docs/decisions/README.md` for the ADR format.

---

## Step 5: Configure Permissions

Copy the example settings and review it:
```bash
cp .claude/settings.local.json.example .claude/settings.local.json
```

The defaults allow read, edit, write, glob, grep, web search, and basic bash (git, ls, cat, mkdir). Tighten or expand as needed for your workflow.

To allow additional bash commands, add them to the `allow` list:
```json
"Bash(open *)",
"Bash(cp *)",
"Bash(mv *)"
```

To block a capability entirely, add it to the `deny` list:
```json
"WebSearch"
```

---

## Step 6: Initialize Git and Push

```bash
git add .
git commit -m "chore: customize template for [project name]"
git push
```

---

## Verification Checklist

Before starting your first real session, confirm:

- [ ] `CLAUDE.md` header has real project name and description
- [ ] `NEXT.md` has your actual first milestone and at least one task
- [ ] At least one module exists in `modules/`
- [ ] `docs/decisions/` has at least one decision (even "001-use-this-template.md")
- [ ] `.claude/settings.local.json` permissions match your comfort level
- [ ] Git is initialized and remote is set (if using version control)

---

## Quick Reference

| What | Where |
|------|-------|
| Project instructions for Claude | `CLAUDE.md` |
| Current tasks and priorities | `NEXT.md` |
| Module requirements | `modules/[name]/prd.md` |
| Module spec | `modules/[name]/spec.md` |
| Decision history | `docs/decisions/` |
| Reusable doc starters | `templates/` |
| How-to guides | `guides/` |
| Patterns learned | `lessons.md` |
| Solved problems (detailed) | `docs/solutions/` |
| Multi-session work plans | `.claude/epics/` |
| HTML/CSS mockups | `prototypes/` |

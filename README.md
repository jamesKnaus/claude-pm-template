# claude-pm-template

A Claude Code template for product managers, product owners, and anyone using Claude Code for non-code PM work. Packages opinionated patterns for requirements management, decision logging, module organization, and rapid prototyping.

---

## Who It's For

- Product managers writing PRDs, specs, and user stories
- Product owners managing backlogs and stakeholder alignment
- Researchers and strategists who want traceable decisions
- Anyone using Claude Code as a thinking partner for product work (not engineering)

This template assumes you are **not writing code**. The artifacts here are PRDs, specs, ADRs, HTML mockups, and structured documents.

---

## Quick Start

```bash
# 1. Clone the template
git clone https://github.com/your-org/claude-pm-template.git my-project
cd my-project

# 2. Remove template history (start fresh)
rm -rf .git
git init

# 3. Open in Claude Code
claude .

# 4. Customize CLAUDE.md (update project name, description, rules)
# See SETUP.md for the full customization guide

# 5. Create your first module
# In Claude Code: /module create [name]
```

---

## What's Included

| Category | Location | Description |
|----------|----------|-------------|
| Skills | `.claude/skills/` | 16 slash commands for PM workflows |
| Guides | `guides/` | How-to documentation for requirements, prototyping, planning |
| Templates | `templates/` | Starter files for PRDs, specs, decision logs, risks |
| Rules | `.claude/rules/` | Claude behavior rules for documentation and prototyping |
| Hooks | `.claude/hooks/` | Quality gates that run during /wrap-up |
| Modules | `modules/` | Per-feature PM artifact directories (you populate these) |
| Decisions | `docs/decisions/` | ADR-format decision records |
| Prototypes | `prototypes/` | HTML/CSS mockups |

---

## Directory Structure

```
claude-pm-template/
├── CLAUDE.md                        # Claude Code instructions (customize this)
├── NEXT.md                          # Current backlog and priorities
├── SETUP.md                         # Customization guide
├── lessons.md                       # Curated patterns and learnings
├── README.md                        # This file
│
├── .claude/
│   ├── epics/                       # Multi-session work plans
│   │   └── .gitkeep
│   ├── hooks/
│   │   └── check-docs.sh            # Quality gate: doc freshness
│   ├── rules/
│   │   ├── documentation-work.md    # Rules for cross-referencing and freshness
│   │   └── prototype-rules.md       # Rules for HTML/CSS prototypes
│   ├── settings.local.json          # Claude Code permissions
│   └── skills/                      # 16 slash commands (pm, prd, module, etc.)
│       └── [skill-name]/SKILL.md
│
├── docs/
│   ├── decisions/
│   │   └── README.md                # ADR format and naming conventions
│   ├── solutions/
│   │   └── README.md                # Compound knowledge base guide
│   └── research/
│       └── .gitkeep                 # Time-boxed research notes
│
├── guides/
│   ├── requirements-gathering.md
│   ├── prototype-patterns.md
│   ├── documentation-governance.md
│   ├── planning-strategy.md
│   ├── prompting-techniques.md
│   └── troubleshooting.md
│
├── modules/
│   └── README.md                    # Module structure guide
│
├── prompts/
│   └── agent-template.md            # Custom AI agent system prompt template
│
├── prototypes/
│   └── README.md                    # Prototype rules and structure
│
├── templates/
│   ├── prd-template.md
│   ├── requirements-template.md
│   ├── module-spec-template.md
│   ├── decision-log-template.md
│   ├── risk-register-template.md
│   ├── sprint-planning-template.md
│   ├── stakeholder-update-template.md
│   ├── meeting-notes-template.md
│   └── epic-template.md
│
└── .gitignore
```

---

## Key Concepts

### Module-Centric Organization

Each product feature or area lives in its own `modules/[name]/` directory. Modules are self-contained: PRD, spec, and risk register live together. This prevents cross-contamination and keeps context loading cheap (you only load the module you're working on).

### Session Types

Work is organized into three session types that are never combined:

- **Plan Session** — Explores and produces an epic file. Zero artifact changes outside `.claude/epics/` and `NEXT.md`.
- **Execute Session** — Runs a specific task from an epic. Creates PRDs, specs, prototypes, decisions.
- **Review Session** — Verifies completeness against acceptance criteria. Reports pass/fail. Does not fix issues.

### Compound Knowledge Base

When you solve a non-trivial problem, run `/compound` to capture it in `docs/solutions/`. This builds a searchable KB that persists across sessions, so you never solve the same problem twice.

### Decision Traceability

Every significant decision gets an ADR (Architecture/Any Decision Record) in `docs/decisions/`. Decisions are immutable — they record context, options considered, and the rationale at the time. If a decision is reversed, a new ADR supersedes it.

---

## Core Philosophy

1. **Decisions Are Traceable** — Every significant decision logged in `docs/decisions/` (ADR format). Never lose context on why something was decided.
2. **Requirements Are Living** — PRDs evolve with the project. Stale docs are deleted or replaced — not kept "just in case."
3. **Prototypes Are Disposable** — HTML/CSS mockups prove concepts, then get thrown away. They are never production code.
4. **One Source of Truth** — If content exists in two places, the Source of Truth wins. Delete the duplicate or replace with a link.
5. **Ship Clarity Not Code** — PM artifacts are the product: PRDs, specs, decisions, prototypes. Clarity is the deliverable.

---

## Available Skills

| Skill | Trigger | Description |
|-------|---------|-------------|
| PM Health | `/pm` | Quick audit of NEXT.md, module freshness, open items (~500 tokens) |
| PM Deep | `/pm deep` | Comprehensive audit with parallel sub-agents (~5K tokens) |
| PRD | `/prd [module]` | Guided PRD creation with MoSCoW prioritization |
| Requirements | `/requirements add [module]` | Add/update requirements on existing PRDs |
| Module | `/module` or `/module create [name]` | List modules, show status, scaffold new modules |
| Prototype | `/prototype [name]` | Create HTML/CSS mockup in `prototypes/` |
| Decision Log | `/decision-log` | Create ADR in `docs/decisions/` |
| Stakeholder Update | `/stakeholder-update` | Generate status report from project state |
| Compound | `/compound` | Capture solved problem to `docs/solutions/` |
| Lessons | `/lessons` | View or add entries to `lessons.md` |
| Wrap-Up | `/wrap-up` | End session: commit, update NEXT.md, doc quality gate |
| Onboard | `/onboard` | Quick project context (~90 tokens) |
| Status | `/status` | Show current tasks from NEXT.md |
| Next | `/next` | Auto-continue from highest priority task |
| Epic | `/epic` | Scaffold new epic in `.claude/epics/` |
| Research | `/research [topic]` | Deep exploration with web search capabilities |
| Update Next | `/update-next` | Update NEXT.md with completed/new work |

---

## Customization

See **SETUP.md** for step-by-step instructions on:
- Updating CLAUDE.md for your project
- Creating your first module
- Configuring permissions
- Setting up your decision log

---

## License

MIT — use this template freely. Attribution appreciated but not required.

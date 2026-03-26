---
name: pm
description: Project health check - documentation audits and module freshness
version: 1.0.0
tags: [project-management, documentation, health-check]
examples:
  - trigger: /pm
    description: Quick daily health check (~500 tokens)
  - trigger: /pm deep
    description: Comprehensive audit with parallel sub-agents (~5K tokens)
  - trigger: /pm tokens
    description: Token efficiency analysis from session JSONL data
---

## Overview

Run a project health check. Three modes: quick (default), deep audit, and token efficiency analysis.

---

## Quick Mode (`/pm`)

~500 tokens. Direct reads only — no sub-agents.

1. Read `NEXT.md` — check for completed items `[x]` that should be archived, and tasks that have been sitting too long.
2. Run `git log --oneline -5` — identify recent changes without corresponding doc updates.
3. Module freshness — scan `modules/*/README.md` for "Last updated" dates vs git log for the same module directory.
4. Output a one-paragraph summary with a health score 0–100.

Health score rubric:
- 100: NEXT.md is lean, docs are fresh, no stale modules
- 80–99: Minor staleness, 1–2 items needing attention
- 60–79: Multiple stale docs or NEXT.md bloat
- Below 60: Significant drift — recommend deep mode

---

## Deep Mode (`/pm deep`)

~5K tokens. Spawn 3 parallel Haiku sub-agents, then synthesize on the main thread.

**Agent A — Doc Quality Audit:**
- Scan all modules, guides, and templates
- Flag: stale content, broken cross-references, duplicates
- Report per-file issues

**Agent B — Module Completeness:**
- For each module in `modules/*/`, check for: README.md, prd.md, spec.md, risks.md
- Rate completeness 0–100 per module
- Flag modules missing critical artifacts

**Agent C — Backlog Extraction:**
- Scan NEXT.md, lessons.md, and all docs in `docs/`
- Extract TODO, TBD, and FIXME items
- Prioritize by severity and recency

**Main thread synthesis** (after all agents complete):
- Per-document scores
- Drift items categorized as: Critical / Warning / Info
- Prioritized backlog (top 10 actionable items)
- Proposed actions with effort estimates

---

## Tokens Mode (`/pm tokens`)

~1K tokens. Run inline Python analysis on JSONL session files.

Steps:
1. Locate JSONL session files (check `.claude/sessions/` or prompt user for path)
2. Run inline Python to parse and aggregate:
   - 7-day baseline: total tokens, daily average
   - Model mix: breakdown by model (Haiku / Sonnet / Opus)
   - Cache efficiency: cache_read_tokens / total_tokens ratio
   - Outlier sessions: sessions using >2x the daily average
   - Anti-pattern flags: sessions with zero cache hits, all-Opus sessions for simple tasks

3. Report format:
   ```
   7-day Summary
   Total tokens: X
   Daily avg: X
   Cache efficiency: X%

   Model Mix
   Haiku: X% | Sonnet: X% | Opus: X%

   Outliers (>2x avg)
   - [session-id]: X tokens

   Anti-Patterns
   - [flag]: [description]
   ```

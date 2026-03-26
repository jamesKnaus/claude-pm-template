---
name: research
description: Deep exploration with web research capabilities
version: 1.0.0
tags: [research, exploration, web-search]
examples:
  - trigger: /research [topic]
    description: Research a topic using codebase and web sources
---

## Overview

Deep research on a topic using both project files and external web sources. Produces a structured report with findings, source URLs, and recommendations. Suitable for market research, competitive analysis, technical exploration, and best-practices discovery.

---

## Workflow

### 1. Define Scope

At the start, confirm with the user:
- What type of research? (market research / competitive analysis / technical exploration / best practices / other)
- What is the specific question or decision this research should inform?
- Is there a time limit or depth preference? (quick scan vs. thorough investigation)

### 2. Internal Discovery

Before going external, search the project for existing related content:
- Glob for related files in `docs/`, `modules/`, `docs/research/`
- Grep for the topic keyword across project files
- Read any relevant existing research notes (do not re-research what is already captured)

If strong internal coverage exists, note it and confirm with user before continuing to web research.

### 3. Web Research

Use WebSearch and WebFetch for external sources. Strategies by type:

| Research Type | Search Strategy |
|---------------|----------------|
| Market research | Industry reports, market sizing, analyst data |
| Competitive analysis | Competitor product pages, review sites, feature comparisons |
| Technical exploration | Official docs, GitHub repos, benchmarks |
| Best practices | Industry guides, frameworks, practitioner blogs |

For each web source:
- Record the URL
- Note the date of the content (prefer sources from the last 2 years)
- Extract only the relevant finding — do not summarize entire pages

### 4. Deep Analysis

After gathering data:
- Synthesize internal and external findings
- Identify patterns, conflicts, and gaps
- Connect findings to the specific decision or question defined in step 1

### 5. Generate Report

Structure:
```markdown
# Research: [Topic]

**Date:** [YYYY-MM-DD]
**Question:** [The specific question this research answers]
**Type:** [market / competitive / technical / best-practices]

## Overview

[2–3 sentence executive summary of findings]

## Key Findings

1. [Finding with evidence]
2. [Finding with evidence]
3. [Finding with evidence]

## Sources

- [Source Title](URL) — [one sentence description, date]
- [Source Title](URL) — [one sentence description, date]

## Recommendations

Based on the research:
- [Actionable recommendation 1]
- [Actionable recommendation 2]

## Related Project Files

- [file path] — [why it's relevant]
- [file path] — [why it's relevant]

## Open Questions

- [Question that requires further research or a decision]
```

### 6. Save Research

If the research is substantial (more than 3 key findings):
- Save to `docs/research/[topic-slug].md`
- Note that research docs are read-only after the session (no editing in future sessions — create a new file instead)

If the research is light (1–2 quick lookups):
- Print to console only, do not save

---

## Rules

- Always provide source URLs for web findings. Never cite a web source without a URL.
- Mark the date of web sources. Prefer recent content.
- Do not fabricate findings — if a source does not say something, do not attribute it.
- Research sessions are exploratory — do not make decisions or write PRDs during research. Findings inform decisions; decisions come after.
- If internal content already covers the topic thoroughly, say so and stop — do not duplicate.

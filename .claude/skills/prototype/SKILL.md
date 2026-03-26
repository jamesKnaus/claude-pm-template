---
name: prototype
description: Scaffold HTML/CSS prototype mockups
version: 1.0.0
tags: [prototype, html, css, mockup]
examples:
  - trigger: /prototype [name]
    description: Create a new HTML/CSS prototype
  - trigger: /prototype list
    description: List existing prototypes
---

## Overview

Create disposable HTML/CSS prototype mockups. No JavaScript frameworks, no build tools, no npm. Prototypes live in `prototypes/[name]/index.html`.

Purpose: prove UI/UX concepts quickly. Prototypes are throwaway — they inform decisions, not production code.

---

## Create Mode (`/prototype [name]`)

1. Validate the name: lowercase, kebab-case. Reject if invalid.
2. Check if `prototypes/[name]/` already exists — ask user if they want to overwrite.
3. Read `guides/prototype-patterns.md` if it exists for project-specific patterns (colors, fonts, spacing).
4. Ask the user:
   - What layout type? (dashboard, form, list, landing page, navigation flow, other)
   - What elements to include? (cards, tables, buttons, modals, charts, etc.)
   - Any specific color scheme or brand guidelines to follow?
   - Desktop or mobile viewport (or both with media query)?
5. Generate `prototypes/[name]/index.html` with:
   - Inline `<style>` block — no external CSS files required
   - Semantic HTML structure (nav, main, section, article, aside, footer)
   - Clean, readable CSS — use CSS custom properties for colors and spacing
   - Placeholder content (realistic-looking fake data, not "Lorem ipsum" unless appropriate)
   - Responsive basics if requested
6. Confirm: "Created prototypes/[name]/index.html — open in browser to view."

Rules:
- NO JavaScript frameworks (no React, Vue, Alpine)
- NO build tools (no Webpack, Vite, Parcel)
- NO npm dependencies
- Inline JavaScript is allowed for simple interactions (toggle, accordion, tab switch) — keep it minimal
- Prototypes are disposable. Do not over-engineer.
- Use `<!-- [section name] -->` comments to delineate major regions

---

## List Mode (`/prototype list`)

1. Glob `prototypes/*/index.html` to find all prototypes.
2. For each, get the last modified date via `git log --format="%ar" -1 -- prototypes/[name]/index.html` or file system.
3. Output a simple table:

   ```
   Prototype         Last Modified
   ─────────────────────────────────
   auth-flow         3 days ago
   dashboard-v1      2 weeks ago
   onboarding        5 days ago
   ```

4. If no prototypes exist: "No prototypes yet. Run `/prototype [name]` to create one."

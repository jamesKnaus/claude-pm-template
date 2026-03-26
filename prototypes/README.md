# Prototypes

This directory contains HTML/CSS mockups that prove UI and UX concepts before committing to implementation.

---

## What Goes Here

Prototypes are visual, interactive (within HTML/CSS limits) mockups that answer the question: "Does this design communicate what we intend?" They are not production code. They will be thrown away.

Good candidates for prototyping:
- New screen or page layouts
- Onboarding flows (multiple states as separate pages)
- Navigation and information architecture
- Form designs and input patterns
- Dashboard and data presentation layouts

---

## Rules

- **HTML and CSS only** — no JavaScript frameworks, no build tools
- **No npm** — must open directly in a browser: `open prototypes/[name]/index.html`
- **Disposable** — when a prototype has served its purpose, archive or delete it
- **One concept per directory** — each prototype gets its own folder

See `.claude/rules/prototype-rules.md` for the full ruleset.

---

## Structure

```
prototypes/
  ├── [name]/
  │   ├── index.html        # Entry point (required)
  │   └── assets/           # Images, additional CSS (optional)
  └── archive/              # Retired prototypes (optional)
```

---

## How to Create a Prototype

Run `/prototype [name]` in Claude Code to scaffold the directory and a starter `index.html`.

Or create the directory and `index.html` manually. The only requirement is that it opens in a browser without a server.

---

## Prototype Lifecycle

1. **Create** — scaffold with `/prototype [name]` or manually
2. **Iterate** — update HTML/CSS until the concept is clear
3. **Present** — share the file directly or take screenshots for async review
4. **Retire** — once the concept is captured in a PRD or spec, archive or delete the prototype

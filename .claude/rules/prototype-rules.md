# Prototype Rules

## Technology Constraints

- **HTML and CSS only** — no JavaScript frameworks, no build tools, no bundlers
- **No npm** — do not create `package.json`, `node_modules`, or any npm artifacts
- **No webpack, Vite, Parcel, or similar** — prototypes must open directly in a browser via `open index.html`
- Inline styles are fine. A shared `prototypes/base.css` is allowed. No CSS frameworks required, but a CDN link to a CSS-only library (e.g., bare reset) is acceptable if it loads from a URL — no local installs

## File Structure

Every prototype lives in its own directory:

```
prototypes/[name]/
  └── index.html      # Single file or entry point
```

Use `prototypes/[name]/assets/` for images or additional CSS files if needed. Keep it minimal.

## Purpose and Lifecycle

- Prototypes **prove concepts** — they are not production code and will not ship
- When a prototype has served its purpose, archive it in `prototypes/archive/` or delete it
- Do not invest in polish beyond what is needed to communicate the concept
- If a prototype requires JavaScript logic to demonstrate, reconsider the approach — often static HTML states (e.g., "state A" and "state B" as separate pages) communicate just as well

## Creating a Prototype

Run `/prototype [name]` in Claude Code to scaffold the directory and a starter `index.html`.

Or create it manually — the only requirement is that `prototypes/[name]/index.html` opens directly in a browser without a server.

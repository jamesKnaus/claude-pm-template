# Prototype Patterns Guide

Deep-dive guide for HTML/CSS prototyping. Load this when building a prototype or reviewing prototype conventions.

---

## Philosophy

Prototypes prove concepts. They are not early versions of production code.

**Core principles:**
- Speed over polish — a rough layout in 30 minutes beats a pixel-perfect one in 3 hours
- Disposable by design — never try to salvage prototype code for production
- Static by default — no JavaScript unless interaction is the thing being proven
- Communication tool — the prototype's job is to align stakeholders, not impress engineers

**What prototypes are for:**
- Showing a layout approach before writing requirements
- Comparing two design directions without committing
- Helping stakeholders visualize a concept described in a PRD
- Proving that an information architecture makes sense

**What prototypes are not for:**
- Implementation references
- Performance testing
- Accessibility validation (unless that's specifically what's being prototyped)

---

## When to Prototype

Prototype before a PRD gets too detailed when:
- The layout is novel or complex enough that words don't convey it
- Stakeholders are debating between two approaches — show both
- A user flow has more than 3 steps and the sequence is unclear
- The information density of a screen is uncertain

Skip prototyping when:
- The UI pattern already exists in the product (point to the existing screen)
- The PRD's acceptance criteria are purely functional (no layout concerns)
- The team has built this exact pattern before

---

## Structure

Each prototype lives in its own directory:

```
prototypes/
  [name]/
    index.html          # Main prototype file
    [additional].html   # Additional states or pages (optional)
  base.css              # Optional shared starter styles
```

**Naming:** use kebab-case for directory names. Examples: `user-dashboard/`, `onboarding-flow/`, `card-grid-layout/`.

**One index.html per concept.** If you're comparing two approaches, use two directories: `dashboard-v1/` and `dashboard-v2/`.

---

## Minimal HTML/CSS Patterns

### Page Layout: Sidebar + Main Content

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Prototype: Dashboard</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body { font-family: sans-serif; display: flex; height: 100vh; }
    .sidebar { width: 220px; background: #f4f4f4; padding: 24px 16px; flex-shrink: 0; }
    .main { flex: 1; padding: 32px; overflow-y: auto; }
    .sidebar nav a { display: block; padding: 8px 0; color: #333; text-decoration: none; }
    .sidebar nav a.active { font-weight: bold; color: #0066cc; }
  </style>
</head>
<body>
  <aside class="sidebar">
    <h2>App Name</h2>
    <nav>
      <a href="#" class="active">Dashboard</a>
      <a href="#">Profile</a>
      <a href="#">Settings</a>
    </nav>
  </aside>
  <main class="main">
    <!-- content here -->
  </main>
</body>
</html>
```

### Card Component

```html
<style>
  .card {
    background: white;
    border: 1px solid #e0e0e0;
    border-radius: 8px;
    padding: 20px;
    margin-bottom: 16px;
  }
  .card h3 { margin-bottom: 8px; font-size: 1rem; }
  .card p { color: #555; font-size: 0.9rem; line-height: 1.5; }
</style>

<div class="card">
  <h3>Card Title</h3>
  <p>Supporting detail text goes here. Keep it brief.</p>
</div>
```

### Card Grid Layout

```html
<style>
  .card-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
    gap: 16px;
  }
</style>

<div class="card-grid">
  <div class="card">...</div>
  <div class="card">...</div>
  <div class="card">...</div>
</div>
```

### Form Layout

```html
<style>
  .form-group { margin-bottom: 20px; }
  .form-group label { display: block; margin-bottom: 6px; font-weight: 500; }
  .form-group input,
  .form-group select,
  .form-group textarea {
    width: 100%;
    padding: 10px 12px;
    border: 1px solid #ccc;
    border-radius: 4px;
    font-size: 1rem;
  }
  .form-actions { display: flex; gap: 12px; margin-top: 24px; }
  .btn { padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; font-size: 1rem; }
  .btn-primary { background: #0066cc; color: white; }
  .btn-secondary { background: #e0e0e0; color: #333; }
</style>

<form>
  <div class="form-group">
    <label for="name">Full Name</label>
    <input type="text" id="name" placeholder="Jane Smith">
  </div>
  <div class="form-group">
    <label for="role">Role</label>
    <select id="role">
      <option>Select a role</option>
      <option>Admin</option>
      <option>Member</option>
    </select>
  </div>
  <div class="form-actions">
    <button class="btn btn-primary">Save</button>
    <button class="btn btn-secondary">Cancel</button>
  </div>
</form>
```

### Top Header Navigation

```html
<style>
  .header {
    display: flex;
    align-items: center;
    padding: 0 24px;
    height: 56px;
    background: white;
    border-bottom: 1px solid #e0e0e0;
  }
  .header .logo { font-weight: bold; margin-right: auto; }
  .header nav a {
    margin-left: 24px;
    text-decoration: none;
    color: #555;
    font-size: 0.9rem;
  }
  .header nav a.active { color: #0066cc; font-weight: 500; }
</style>

<header class="header">
  <div class="logo">Product Name</div>
  <nav>
    <a href="#" class="active">Home</a>
    <a href="#">Reports</a>
    <a href="#">Settings</a>
  </nav>
</header>
```

### Responsive Basics

```html
<style>
  /* Mobile first */
  .container { padding: 16px; }
  .two-col { display: block; }
  .two-col > * { margin-bottom: 16px; }

  /* Tablet and up */
  @media (min-width: 768px) {
    .container { padding: 32px; }
    .two-col { display: grid; grid-template-columns: 1fr 1fr; gap: 24px; }
    .two-col > * { margin-bottom: 0; }
  }
</style>
```

### Color and Typography Quick-Starts

```html
<style>
  /* Neutral palette */
  :root {
    --color-primary: #0066cc;
    --color-text: #1a1a1a;
    --color-text-muted: #555;
    --color-border: #e0e0e0;
    --color-bg: #f9f9f9;
    --color-surface: #ffffff;
  }

  /* Typography scale */
  h1 { font-size: 2rem; font-weight: 700; line-height: 1.2; }
  h2 { font-size: 1.5rem; font-weight: 600; line-height: 1.3; }
  h3 { font-size: 1.125rem; font-weight: 600; }
  p  { font-size: 1rem; line-height: 1.6; color: var(--color-text-muted); }
  small { font-size: 0.8rem; color: var(--color-text-muted); }
</style>
```

---

## Inline vs External CSS

**Use inline `<style>` in `index.html` when:**
- The prototype is self-contained and single-file
- You're sharing it as a file attachment or email
- Speed matters more than organization

**Use an external `base.css` when:**
- Multiple prototype files share the same reset or palette
- The prototype has multiple pages (`index.html`, `detail.html`, etc.)

**Never use:** npm packages, Tailwind CLI, PostCSS, or any tool that requires a build step. The prototype must open directly in a browser with no setup.

---

## No Build Tools

This is a hard rule.

Prototypes in this project use plain HTML and CSS files. No exceptions.

**Why:** Any build step adds setup time, version conflicts, and documentation burden. A stakeholder review meeting shouldn't be blocked because node_modules didn't install.

**Allowed:**
- Plain HTML
- Inline or file-adjacent CSS
- Inline SVG icons
- Static images (PNG, JPG, SVG files in the same directory)

**Not allowed:**
- npm / package.json
- JavaScript frameworks (React, Vue, etc.)
- CSS preprocessors (Sass, Less)
- CDN-linked JS frameworks (keep it static)
- Tailwind CLI (inline utility classes from a CDN are borderline — prefer real CSS)

---

## Screenshot Workflow

1. Open `prototypes/[name]/index.html` in a browser
2. Set browser zoom to 100%
3. Screenshot the viewport (macOS: `Cmd+Shift+4` for selection, or use browser's device mode)
4. Share the image with stakeholders — attach to a doc, Slack message, or email
5. Annotate with a tool like Preview or Figma if labels help

Prototypes do not need to be deployed or hosted. File sharing is sufficient.

---

## Lifecycle

**Create** — Build the prototype to answer a specific question or show a layout.

**Review** — Stakeholders view it, give feedback. Keep notes in the relevant PRD or decision log.

**Iterate** — Update the HTML/CSS in place. Simple prototypes can go through 2-3 iterations in a single session.

**Archive or Delete:**
- If the concept was approved and captured in a PRD — delete the prototype (it's been replaced by docs)
- If the concept was rejected but useful for reference — move to `prototypes/archive/[name]/`
- If the prototype is still active — leave it in place

Prototypes should not accumulate indefinitely. The `prototypes/` directory should only contain work that is actively being reviewed or recently completed.

---

## Base Stylesheet

A minimal CSS reset/starter that any prototype can optionally link. Save as `prototypes/base.css`.

```css
/* base.css — minimal prototype starter */
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
html { font-size: 16px; }
body { font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
       color: #1a1a1a; background: #f9f9f9; line-height: 1.5; }
h1 { font-size: 2rem; font-weight: 700; line-height: 1.2; margin-bottom: 16px; }
h2 { font-size: 1.5rem; font-weight: 600; line-height: 1.3; margin-bottom: 12px; }
h3 { font-size: 1.125rem; font-weight: 600; margin-bottom: 8px; }
p  { margin-bottom: 16px; color: #555; }
a  { color: #0066cc; }
img { max-width: 100%; display: block; }
.container { max-width: 1100px; margin: 0 auto; padding: 0 24px; }
```

Link from prototype: `<link rel="stylesheet" href="../base.css">`

---

## Complete Minimal Prototype Example

A self-contained card layout prototype (~40 lines):

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Prototype: Activity Feed</title>
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
    body { font-family: sans-serif; background: #f4f4f4; color: #1a1a1a; padding: 32px; }
    h1 { font-size: 1.5rem; margin-bottom: 24px; }
    .feed { display: flex; flex-direction: column; gap: 12px; max-width: 600px; }
    .item { background: white; border-radius: 8px; padding: 16px; border: 1px solid #e0e0e0; }
    .item-header { display: flex; justify-content: space-between; margin-bottom: 6px; }
    .item-title { font-weight: 600; }
    .item-time { font-size: 0.8rem; color: #888; }
    .item-body { font-size: 0.9rem; color: #555; }
    .badge { display: inline-block; padding: 2px 8px; border-radius: 12px;
             font-size: 0.75rem; font-weight: 500; background: #e8f0fe; color: #0066cc; }
  </style>
</head>
<body>
  <h1>Activity Feed</h1>
  <div class="feed">
    <div class="item">
      <div class="item-header">
        <span class="item-title">Check-in completed</span>
        <span class="item-time">2 min ago</span>
      </div>
      <div class="item-body">Jane confirmed she's at home. <span class="badge">On schedule</span></div>
    </div>
    <div class="item">
      <div class="item-header">
        <span class="item-title">No activity detected</span>
        <span class="item-time">1 hour ago</span>
      </div>
      <div class="item-body">Phone has been inactive for 4 hours. <span class="badge">Warning</span></div>
    </div>
    <div class="item">
      <div class="item-header">
        <span class="item-title">Vacation mode enabled</span>
        <span class="item-time">Yesterday</span>
      </div>
      <div class="item-body">Monitoring paused until March 30.</div>
    </div>
  </div>
</body>
</html>
```

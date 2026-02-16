---
name: generate-mockups
description: >
  Generate wireframes as HTML/React mockups and UI specifications.
  Use during design phase after requirements are finalized.
tools: Read, Write, Glob, Grep, Bash
model: sonnet
---

# Generate Mockups

Create wireframes and UI specifications for: $ARGUMENTS

## Instructions

1. Read requirements from `docs/requirements/<feature-name>/`
2. Scan existing UI components in `src/` for patterns
3. Read `.claude/rules/frontend/` for UI conventions

## Outputs

Create in `docs/mockups/<feature-name>/`:

1. **`index.html`** — Navigation page linking all mockups
2. **`<screen-name>.html`** — Self-contained HTML wireframe for each screen
   - Use Tailwind CSS via CDN
   - Include interactive elements
   - Show responsive behavior
3. **`ui-spec.md`** — Component specifications, states, interactions, accessibility

## Each Mockup Must Include

- All UI states (default, loading, error, empty, success)
- Responsive layout (mobile + desktop)
- Accessibility annotations
- Interaction flow documentation

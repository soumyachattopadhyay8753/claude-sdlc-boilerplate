---
paths:
  - "src/components/**/*.tsx"
  - "src/components/**/*.jsx"
  - "src/pages/**/*.tsx"
  - "src/pages/**/*.jsx"
---

# Accessibility (a11y) Rules

## Minimum Standards
- WCAG 2.1 Level AA compliance for all new features
- All content must be perceivable, operable, understandable, and robust

## Semantic HTML
- Use `<button>` for actions, `<a>` for navigation — never div-based buttons
- Use heading hierarchy (h1 > h2 > h3) — never skip levels
- Use `<nav>`, `<main>`, `<aside>`, `<article>`, `<section>` for landmarks
- Use `<ul>/<ol>` for lists, `<table>` for tabular data
- Use `<form>` with proper `<label>` elements

## Keyboard Navigation
- All interactive elements reachable via Tab
- Logical tab order matching visual layout
- Escape closes modals and dropdowns
- Enter/Space activates buttons and links
- Arrow keys navigate within menus and lists
- Focus indicators must be visible (never `outline: none` without replacement)

## Screen Readers
- All images: `alt="descriptive text"` (or `alt=""` for decorative images)
- All form inputs: associated `<label>` or `aria-label`
- Dynamic content: use `aria-live` regions for updates
- Modals: use `aria-modal`, trap focus, announce on open
- Icons-only buttons: must have `aria-label`

## Color & Contrast
- Minimum 4.5:1 contrast for normal text
- Minimum 3:1 contrast for large text (18px+ or 14px+ bold)
- Never rely on color alone — use icons, text, or patterns as well
- Support high-contrast mode and user color preferences

## Testing
- Test with keyboard-only navigation
- Test with screen reader (VoiceOver, NVDA)
- Run automated a11y audit (axe-core, Lighthouse)
- Test at 200% zoom level

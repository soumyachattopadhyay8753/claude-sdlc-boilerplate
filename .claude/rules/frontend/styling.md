---
paths:
  - "src/**/*.css"
  - "src/**/*.scss"
  - "src/**/*.module.css"
  - "src/components/**/*.tsx"
  - "src/pages/**/*.tsx"
---

# Styling Rules

## Approach
- Use CSS Modules or a CSS-in-JS solution (styled-components, Tailwind) — be consistent
- Never use global CSS for component-specific styles
- Use design tokens / CSS custom properties for colors, spacing, fonts
- Follow the project's existing styling approach — don't mix different systems

## Naming
- CSS class names: kebab-case (`user-profile-card`)
- CSS variables: `--color-primary`, `--spacing-md`, `--font-heading`
- Follow BEM convention if using plain CSS: `block__element--modifier`

## Responsive Design
- Mobile-first approach — base styles for mobile, media queries for larger screens
- Use relative units (rem, em, %) over fixed pixels where possible
- Standard breakpoints: 480px (mobile), 768px (tablet), 1024px (desktop), 1280px (wide)
- Test all components at each breakpoint

## Consistency
- Use spacing scale: 4px, 8px, 12px, 16px, 24px, 32px, 48px, 64px
- Use typography scale: consistent font sizes across the application
- Colors come from the design system — never use one-off hex values
- Border radius, shadows, and transitions should be consistent

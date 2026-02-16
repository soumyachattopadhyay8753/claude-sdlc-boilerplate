---
paths:
  - "src/components/**/*.tsx"
  - "src/components/**/*.jsx"
  - "src/pages/**/*.tsx"
  - "src/pages/**/*.jsx"
  - "src/hooks/**/*.ts"
  - "src/hooks/**/*.tsx"
---

# React / Frontend Rules

## Components
- Use functional components with hooks — no class components
- One component per file — file name matches component name
- Extract reusable logic into custom hooks in `src/hooks/`
- All components must have TypeScript prop type definitions
- Use default prop values instead of defaultProps
- Destructure props in the function signature

## State Management
- Use local state (useState) for component-specific state
- Use context for shared state that doesn't change frequently
- Use a state management library (Redux, Zustand) for complex global state
- Never store derived data in state — compute it
- Initialize state with meaningful defaults

## Performance
- Use React.memo for components that receive the same props frequently
- Use useMemo for expensive computations
- Use useCallback for functions passed as props to child components
- Avoid creating objects/arrays inline in JSX (causes unnecessary re-renders)
- Lazy load routes and heavy components with React.lazy

## Side Effects
- All side effects in useEffect with proper dependency arrays
- Clean up side effects (intervals, subscriptions, event listeners)
- Never set state in useEffect without a dependency check (infinite loop risk)
- Use AbortController for cancellable fetch requests

## Forms
- Use controlled components for form inputs
- Validate on blur and on submit
- Show clear error messages next to the relevant field
- Disable submit button while processing
- Preserve user input on validation failure

## Accessibility
- All interactive elements must be keyboard accessible
- Use semantic HTML elements (button, nav, main, article)
- All images must have alt text
- Form inputs must have associated labels
- Use ARIA attributes when semantic HTML isn't sufficient
- Maintain logical tab order
- Color must not be the only way to convey information
- Minimum contrast ratio: 4.5:1 for normal text, 3:1 for large text

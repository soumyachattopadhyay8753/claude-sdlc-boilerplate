# General Coding Standards

## Language & Types
- Use the project's primary language with strict mode enabled (TypeScript strict, Python type hints, etc.)
- No `any` types — always use proper typing
- Define interfaces/types for all data structures
- Use enums or union types for fixed value sets

## Functions
- Maximum 50 lines per function (excluding comments and blank lines)
- Each function does one thing (Single Responsibility)
- Use descriptive names: `calculateTotalPrice()` not `calc()` or `doStuff()`
- Limit to 4 parameters — use an options object for more
- Avoid side effects in functions that return values

## Files
- Maximum 300 lines per file (excluding comments and blank lines)
- One primary export per file (class, component, or module)
- Group related functionality in directories with an index file
- File names use kebab-case: `user-service.ts`, `auth-middleware.py`

## Naming Conventions
- Variables and functions: `camelCase` (JS/TS) or `snake_case` (Python)
- Classes and types: `PascalCase`
- Constants: `UPPER_SNAKE_CASE`
- Private members: prefix with `_` (Python) or use `#` private fields (JS/TS)
- Boolean variables: prefix with `is`, `has`, `can`, `should`

## Code Organization
- Imports at the top, grouped by: external → internal → relative
- Constants and type definitions after imports
- Main logic in the middle
- Exports at the bottom (if not using default export)
- No circular dependencies

## Comments & Documentation
- JSDoc/docstring on every public function, class, and method
- Inline comments only for complex or non-obvious logic
- No commented-out code — use version control instead
- TODO comments must include a ticket reference: `// TODO(JIRA-123): description`

## Error Handling
- Never swallow errors silently (empty catch blocks)
- Use typed error classes for different error categories
- Log errors with context (timestamp, user, action, error details)
- Propagate errors to appropriate handlers — don't log and rethrow

## General
- No `console.log` in production code — use a proper logger
- No magic numbers — use named constants
- Prefer early returns over deep nesting
- Prefer `const` over `let`, never use `var`
- Use strict equality (`===`) not loose equality (`==`)
- Remove all dead code before committing

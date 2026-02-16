---
name: generate-code
description: >
  Generate production-quality source code from requirements, mockups, and test cases.
  Follows project patterns and coding standards rigorously.
tools: Read, Write, Edit, Glob, Grep, Bash
model: sonnet
---

# Generate Code

Generate implementation code for: $ARGUMENTS

## Instructions

1. Read `CLAUDE.md` for project architecture
2. Read ALL rules in `.claude/rules/` — these are non-negotiable
3. Read requirements from `docs/requirements/<feature-name>/`
4. Read mockups from `docs/mockups/<feature-name>/`
5. Read test cases from `tests/` for the feature
6. **Critically:** Scan existing `src/` to match patterns exactly

## Code Generation Principles

- Match existing project structure and patterns
- No `any` types — use proper typing
- Max 50 lines per function, 300 lines per file
- Validate all inputs at boundaries
- Handle all error cases
- JSDoc/docstring on all public interfaces
- Never hardcode secrets

## Outputs

Generate source files in `src/` following the project structure:
- Data models / types
- Service layer / business logic
- API endpoints / controllers
- UI components (if frontend)
- Utility functions

## Verification

After generating code:
1. Verify it compiles without errors
2. Run existing tests to confirm no regressions
3. Check all rules are followed

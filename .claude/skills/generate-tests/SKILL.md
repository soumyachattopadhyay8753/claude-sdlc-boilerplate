---
name: generate-tests
description: >
  Generate unit, integration, and e2e test cases from requirements
  and acceptance criteria. Use during test planning phase.
tools: Read, Write, Glob, Grep, Bash
model: sonnet
---

# Generate Tests

Generate comprehensive test cases for: $ARGUMENTS

## Instructions

1. Read requirements from `docs/requirements/<feature-name>/`
2. Read acceptance criteria — each scenario becomes at least one test
3. Scan existing test patterns in `tests/` to match project style
4. Read `.claude/rules/testing.md` for testing standards
5. Identify the test framework from `package.json` or `pyproject.toml`

## Outputs

### 1. Test Plan (`docs/test-plans/<feature-name>/test-plan.md`)
- Scope and strategy
- Test matrix (story → test type → count)
- Test data requirements

### 2. Unit Tests (`tests/unit/<feature-name>/`)
- One test file per module/component
- Cover: happy path, edge cases, error scenarios
- Follow project naming conventions

### 3. Integration Tests (`tests/integration/<feature-name>/`)
- API endpoint tests (all CRUD operations)
- Database interaction tests
- Authentication/authorization tests

### 4. E2E Tests (`tests/e2e/<feature-name>/`)
- Critical user flow tests
- Cross-feature interaction tests

### 5. Test Data Fixtures (`tests/fixtures/<feature-name>/`)
- Valid data for happy paths
- Invalid data for error tests
- Edge case data

## Quality Checks

- Every acceptance criteria has at least one corresponding test
- 80% coverage target achievable
- Tests are independent (no shared state)
- Descriptive test names following "should...when..." pattern

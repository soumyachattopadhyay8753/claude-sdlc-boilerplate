---
name: run-tests
description: >
  Execute all test suites and report results with coverage.
  Use during testing phase or for ad-hoc test verification.
tools: Read, Bash, Glob, Grep
model: haiku
---

# Run Tests

Execute test suites and report results.

## Instructions

1. Read `CLAUDE.md` for the project's test commands
2. Check `package.json` or `pyproject.toml` for test scripts
3. Execute tests in order: unit → integration → e2e
4. Collect coverage data

## Execution

```bash
# Try project-specific commands first
npm test -- --coverage
# or
pytest --cov --cov-report=term-missing
```

## Report Format

Provide a structured report with:
- Total tests, passed, failed, skipped
- Coverage percentage (line, branch, function)
- List of failed tests with error details
- Quality gate status (pass if: 0 failures AND >= 80% coverage)

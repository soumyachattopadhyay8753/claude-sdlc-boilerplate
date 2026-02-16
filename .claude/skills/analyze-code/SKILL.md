---
name: analyze-code
description: >
  Run static analysis, complexity checks, and code quality scoring.
  Use during quality gates or for ad-hoc code health assessment.
tools: Read, Bash, Glob, Grep
model: sonnet
---

# Analyze Code

Perform code quality analysis on: $ARGUMENTS (default: entire src/ directory)

## Instructions

1. Read `.claude/skills/analyze-code/rules/` for thresholds
2. Run available linters and type checkers
3. Analyze complexity metrics manually if tools aren't installed
4. Score the code quality

## Checks

1. **Linting** — ESLint/Flake8/Pylint errors
2. **Type checking** — TypeScript/MyPy errors
3. **Complexity** — Functions > 50 lines, files > 300 lines, cyclomatic > 10
4. **Duplication** — Repeated code blocks
5. **Dependencies** — `npm audit` / `pip-audit`

## Quality Score

```
Score = 100 - (critical × 15) - (warnings × 5) - (info × 1)
A: 90-100 | B: 80-89 | C: 70-79 | D: 60-69 | F: < 60
```

Gate passes when: score >= 70 (C or better)

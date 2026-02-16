# Project: [PROJECT_NAME]

> **Claude SDLC Boilerplate** — Multi-agent automated software development lifecycle.
> Clone this repo, run `./scripts/setup-project.sh`, and start building.

## Architecture

- **Tech Stack:** [TECH_STACK]
- **Framework:** [FRAMEWORK]
- **Database:** [DATABASE]
- **Testing:** [TEST_FRAMEWORK]
- **Package Manager:** [PACKAGE_MANAGER]

## Agent Workflow

This repository uses 10 specialized Claude agents orchestrated in a 6-phase pipeline.

### Quick Start Commands

- `/full-pipeline <feature>` — Run the entire SDLC pipeline end-to-end
- `/generate-requirements <feature>` — Generate PRD, user stories, acceptance criteria
- `/generate-mockups <feature>` — Generate wireframes and UI specifications
- `/generate-tests <module>` — Generate test cases from requirements
- `/generate-code <module>` — Generate source code from specs
- `/review-code <path>` — Run structured code review
- `/run-tests` — Execute all test suites with coverage
- `/analyze-code <path>` — Static analysis and quality scoring
- `/analyze-security` — OWASP checks, dependency audit, secrets scan
- `/fix-issues` — Fix bugs, review comments, and security issues

### Pipeline Phases

1. **Requirements** (Sequential) — Requirements Analyst generates PRD + stories
2. **Design + Test Planning** (Parallel) — UI Designer + Test Architect work simultaneously
3. **Implementation** (Sequential) — Code Generator writes source code
4. **Quality Gates** (Parallel) — Code Reviewer + Analyzer + Security Analyst in parallel
5. **Test Execution** (Sequential) — Test Runner executes suites and collects coverage
6. **Fix & Iterate** (Conditional) — Bug Fixer resolves issues, re-runs gates (max 3x)

## Code Standards

@.claude/rules/general.md
@.claude/rules/security.md
@.claude/rules/testing.md

## Common Commands

```bash
[BUILD_COMMAND]         # Build the project
[DEV_COMMAND]           # Start development server
[TEST_COMMAND]          # Run all tests
[TEST_COV_COMMAND]      # Run tests with coverage
[LINT_COMMAND]          # Lint all files
[FORMAT_COMMAND]        # Format all files
```

## Git Conventions

- **Branch naming:** `feature/<ticket>-<short-description>`, `bugfix/<ticket>-<description>`, `hotfix/<description>`
- **Commit format:** `<type>(<scope>): <description>` (conventional commits)
- **Types:** feat, fix, refactor, test, docs, chore, perf, ci
- **PR requirements:** All quality gates must pass before merge

## Directory Guide

```
src/           — Application source code
tests/         — Test suites (unit, integration, e2e)
docs/          — Generated documentation (requirements, mockups, test plans, architecture)
.claude/       — Claude Code configuration (agents, skills, rules, hooks)
scripts/       — Utility scripts (setup, clone)
```

## Important Context

- All agents are defined in `.claude/agents/` — do NOT modify agent files during normal development
- Rules in `.claude/rules/` are enforced automatically — read them before writing code
- Hooks auto-format and auto-lint on every edit — no manual formatting needed
- The orchestrator agent manages all other agents — use `/full-pipeline` for end-to-end work

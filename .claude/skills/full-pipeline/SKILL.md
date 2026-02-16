---
name: full-pipeline
description: >
  Run the complete SDLC pipeline for a feature — from requirements through
  deployment-ready code. Orchestrates all agents in 6 phases.
tools: Task, Read, Write, Bash, Glob, Grep
model: opus
---

# Full SDLC Pipeline

Execute the complete development pipeline for: $ARGUMENTS

## Pipeline Phases

### Phase 1: Requirements (Sequential)
Launch the `requirements-analyst` agent with the feature description.
Wait for PRD, user stories, and acceptance criteria in `docs/requirements/`.

### Phase 2: Design + Test Planning (Parallel)
Launch simultaneously:
- `ui-designer` agent → mockups in `docs/mockups/`
- `test-architect` agent → test plan and skeletons in `docs/test-plans/` and `tests/`

### Phase 3: Implementation (Sequential)
Launch `code-generator` agent with all artifacts from Phases 1-2.
Verify code compiles and follows project rules.

### Phase 4: Quality Gates (Parallel)
Launch simultaneously:
- `code-reviewer` agent → review report
- `code-analyzer` agent → quality score
- `security-analyst` agent → security report

### Phase 5: Test Execution (Sequential)
Launch `test-runner` agent. Collect results and coverage.

### Phase 6: Fix & Iterate (Conditional, max 3x)
If any gate failed or tests failed:
- Launch `bug-fixer` agent with all issues
- Re-run Phases 4 and 5
- Repeat up to 3 times

## Completion

Report final status:
- All generated artifacts with file paths
- Test results and coverage
- Quality score
- Security scan results
- Number of iterations needed
- Suggested next steps (create PR, deploy, etc.)

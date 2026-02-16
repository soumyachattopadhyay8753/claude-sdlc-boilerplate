---
name: generate-requirements
description: >
  Generate PRD, user stories, and acceptance criteria for a feature.
  Use when starting new feature development.
tools: Read, Write, Glob, Grep, WebSearch
model: opus
---

# Generate Requirements

Generate comprehensive requirements for: $ARGUMENTS

## Instructions

1. Read `CLAUDE.md` for project context
2. Read existing docs in `docs/requirements/` for format consistency
3. Read existing `docs/architecture/` for system constraints
4. Scan `src/` to identify affected modules

## Outputs

Create the following in `docs/requirements/<feature-name>/`:

### 1. PRD (`prd.md`)
Use template: `.claude/skills/generate-requirements/templates/prd-template.md`

### 2. User Stories (`user-stories.md`)
Use template: `.claude/skills/generate-requirements/templates/user-story-template.md`

### 3. Acceptance Criteria (`acceptance-criteria.md`)
Use template: `.claude/skills/generate-requirements/templates/acceptance-criteria-template.md`

## Quality Checks

Before completing, verify:
- PRD has clear problem statement and measurable success metrics
- All user stories follow INVEST criteria
- Every story has Given/When/Then acceptance criteria
- At least 1 happy path, 1 edge case, and 1 error scenario per story
- Technical dependencies and risks are identified

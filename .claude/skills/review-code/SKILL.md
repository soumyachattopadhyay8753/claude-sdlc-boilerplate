---
name: review-code
description: >
  Perform structured code review with checklist. Identifies bugs, security issues,
  code smells, and suggests improvements. Use after code changes or before PRs.
tools: Read, Glob, Grep, Bash
model: opus
---

# Review Code

Perform a structured code review on: $ARGUMENTS

## Instructions

1. Read `CLAUDE.md` for project context
2. Read ALL rules in `.claude/rules/`
3. Read the review checklist: `.claude/skills/review-code/checklists/review-checklist.md`
4. If a feature name is provided, read the requirements for context
5. Identify all changed/new files to review

## Review Categories

Check each category systematically:
- **Correctness** — Does it work? Edge cases? Error handling?
- **Security** — Secrets? Injection? Auth? Input validation?
- **Quality** — Function length? File length? Naming? Duplication?
- **Testing** — Coverage? Happy + error paths? Mocking?
- **Performance** — N+1 queries? Memory? Unnecessary re-renders?
- **Documentation** — JSDoc? Comments? README?

## Output Format

For every issue, provide:
1. **What** is wrong (specific file and line)
2. **Why** it matters (impact)
3. **How** to fix (concrete suggestion)

Categorize as: Critical (must fix), Warning (should fix), Suggestion (nice to have)

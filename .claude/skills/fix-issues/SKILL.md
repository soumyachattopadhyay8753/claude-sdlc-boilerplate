---
name: fix-issues
description: >
  Fix bugs, resolve code review comments, address security vulnerabilities,
  and fix code quality issues. Use after quality gates identify problems.
tools: Read, Write, Edit, Glob, Grep, Bash
model: sonnet
---

# Fix Issues

Resolve issues from quality gate findings.

## Instructions

1. Collect all issues from: test failures, code review, security analysis, code quality
2. Prioritize: critical security → test failures → critical review → quality issues → warnings
3. Fix each issue:
   - Read the issue and surrounding code
   - Understand root cause
   - Apply minimal, targeted fix
   - Verify fix doesn't break anything
4. Generate a fix report

## Fix Strategies

Reference: `.claude/skills/fix-issues/strategies/`

## Rules

- Fix the ROOT CAUSE, not the symptom
- Never modify tests to make them pass (unless the test is wrong)
- Never disable security checks
- Keep changes minimal — only change what's needed
- Verify after each fix

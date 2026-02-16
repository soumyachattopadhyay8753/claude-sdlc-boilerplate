---
name: analyze-security
description: >
  Perform security analysis: OWASP Top 10, dependency audit, secrets detection,
  and vulnerability scanning. Use during quality gates.
tools: Read, Bash, Glob, Grep
model: opus
---

# Analyze Security

Perform comprehensive security analysis on the codebase.

## Instructions

1. Read security policies in `.claude/skills/analyze-security/policies/`
2. Read `.claude/rules/security.md`
3. Scan for hardcoded secrets
4. Audit dependencies for vulnerabilities
5. Review code against OWASP Top 10

## Checks

1. **Secrets Detection** — Hardcoded keys, tokens, passwords
2. **Dependency Audit** — `npm audit` / `pip-audit` for known CVEs
3. **OWASP Top 10** — Injection, auth, XSS, etc.
4. **API Security** — Auth, CORS, rate limiting, input validation

## Gate

Passes when:
- Zero hardcoded secrets
- Zero critical dependency vulnerabilities
- Zero critical OWASP findings
- All API endpoints have authentication (unless explicitly public)

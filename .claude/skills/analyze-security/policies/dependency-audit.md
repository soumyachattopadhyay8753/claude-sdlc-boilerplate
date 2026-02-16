# Dependency Audit Policy

## Audit Commands

```bash
# Node.js
npm audit --json
npm audit --audit-level=critical
npm outdated

# Python
pip-audit --format json
pip-audit --strict

# General
npx snyk test  # (if Snyk is configured)
```

## Severity Levels

| Severity | Action | Timeline |
|----------|--------|----------|
| Critical | Block deployment, fix immediately | Same day |
| High | Fix before next release | Within 1 week |
| Medium | Schedule fix | Within 1 month |
| Low | Monitor | Next maintenance cycle |

## Policy Rules

1. **Zero critical vulnerabilities** in production dependencies
2. **No known high vulnerabilities** without a documented exception
3. **Pin all dependency versions** — no floating ranges (`^` or `~`) in production
4. **Review new dependencies** before adding:
   - Check last update date (< 1 year)
   - Check download count (reasonable adoption)
   - Check issue/PR activity (maintained)
   - Check license compatibility
   - Verify no known vulnerabilities

## Exception Process

If a vulnerability cannot be fixed immediately:
1. Document in `docs/architecture/security-exceptions.md`
2. Include: package, CVE, severity, reason for exception, mitigation, review date
3. Set a review date no more than 30 days out
4. Get approval from security lead

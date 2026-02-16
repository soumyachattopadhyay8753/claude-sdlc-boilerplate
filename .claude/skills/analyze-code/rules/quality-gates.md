# Quality Gate Definitions

## Gate: Code Quality

**Passes when ALL of these are true:**
- Zero lint errors (warnings allowed)
- Zero type errors
- No function exceeds 50 lines
- No file exceeds 300 lines
- No function has cyclomatic complexity > 10
- Quality score >= 70 (C grade or better)
- No critical dependency vulnerabilities

**Fails with advisory when ANY of these are true:**
- Lint warnings > 10
- Functions between 30-50 lines > 5
- Code duplication detected
- TODO/FIXME comments > 5
- Unused exports > 3

## Scoring

| Finding Type | Points Deducted |
|-------------|----------------|
| Critical (lint error, type error, high complexity) | -15 per issue |
| Warning (long function, duplication, unused code) | -5 per issue |
| Info (TODO, naming suggestion) | -1 per issue |

## Grade Scale

| Grade | Score Range | Meaning |
|-------|-----------|---------|
| A | 90-100 | Excellent — production ready |
| B | 80-89 | Good — minor improvements suggested |
| C | 70-79 | Acceptable — passes gate, should improve |
| D | 60-69 | Poor — does not pass gate |
| F | < 60 | Failing — significant issues |

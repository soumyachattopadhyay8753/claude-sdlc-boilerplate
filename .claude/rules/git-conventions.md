# Git Conventions

## Branch Naming
- Feature: `feature/<ticket-id>-<short-description>` (e.g., `feature/PROJ-123-user-auth`)
- Bug fix: `bugfix/<ticket-id>-<short-description>`
- Hotfix: `hotfix/<description>`
- Release: `release/<version>`
- Never commit directly to `main` or `develop`

## Commit Messages
Follow Conventional Commits format:

```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

**Types:** feat, fix, refactor, test, docs, chore, perf, ci, style, build
**Scope:** module or area affected (e.g., auth, api, ui, db)
**Description:** imperative mood, lowercase, no period, max 72 chars

Examples:
- `feat(auth): add JWT token refresh endpoint`
- `fix(api): handle null response from payment service`
- `refactor(db): extract query builder into utility module`
- `test(auth): add integration tests for login flow`

## Pull Requests
- Title follows the same convention as commit messages
- Description includes: what changed, why, how to test
- Link to the relevant ticket/issue
- All quality gates must pass before merge
- At least one approval required
- Squash merge to keep history clean

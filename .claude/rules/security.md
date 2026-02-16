# Security Rules

## Secrets & Credentials
- NEVER hardcode secrets, API keys, passwords, tokens, or connection strings in source code
- All secrets must come from environment variables or a secrets manager
- Never commit `.env` files — use `.env.example` with placeholder values
- Never log secrets, tokens, or passwords — even partially
- Rotate credentials immediately if they are accidentally exposed

## Input Validation
- Validate ALL user input at the boundary (API endpoints, form handlers, CLI args)
- Use schema validation libraries (Zod, Joi, Pydantic) — don't write manual validators
- Validate data types, ranges, lengths, and formats
- Reject unexpected fields — use strict schemas
- Sanitize input before storing or displaying

## Injection Prevention
- SQL: Use parameterized queries or ORM methods — NEVER string concatenation
- Command injection: Never pass user input to shell commands — use argument arrays
- XSS: Escape all user-generated content before rendering in HTML
- Template injection: Use auto-escaping template engines
- Path traversal: Validate file paths — reject `..` and absolute paths

## Authentication & Authorization
- All API endpoints require authentication unless explicitly marked as public
- Implement role-based access control (RBAC) for all protected resources
- Verify resource ownership — users can only access their own data (prevent IDOR)
- Use secure session management (HTTPOnly, Secure, SameSite cookies)
- Implement rate limiting on authentication endpoints
- Hash passwords with bcrypt or argon2 — never store plaintext

## API Security
- Enable CORS only for known origins — never use `*` in production
- Validate Content-Type headers on all endpoints
- Set appropriate security headers (X-Content-Type-Options, X-Frame-Options, CSP)
- Implement request size limits
- Use HTTPS exclusively — redirect HTTP to HTTPS
- Return consistent error responses that don't leak internal details

## Data Protection
- Encrypt sensitive data at rest (PII, financial data, health records)
- Use TLS for all data in transit
- Implement data retention policies — don't store data longer than needed
- Log access to sensitive data for audit trails
- Never expose sensitive fields in API responses unless explicitly needed

## Dependencies
- Audit dependencies regularly with `npm audit` or `pip-audit`
- Never use dependencies with known critical vulnerabilities
- Pin dependency versions — don't use floating ranges in production
- Review new dependencies before adding them — check maintenance status and license
- Prefer well-maintained packages with active communities

## Logging & Monitoring
- Never log sensitive data (passwords, tokens, credit cards, SSNs)
- Log all authentication events (login, logout, failed attempts)
- Log all authorization failures
- Include request IDs in logs for traceability
- Implement alerts for suspicious patterns (brute force, unusual access)

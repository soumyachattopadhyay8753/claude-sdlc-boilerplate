---
paths:
  - "src/**/*.ts"
  - "src/**/*.js"
  - "src/**/*.py"
---

# Error Handling Rules

## Error Classes
- Define typed error classes for different categories:
  - `ValidationError` — invalid input (400)
  - `AuthenticationError` — missing/invalid credentials (401)
  - `AuthorizationError` — insufficient permissions (403)
  - `NotFoundError` — resource doesn't exist (404)
  - `ConflictError` — duplicate resource (409)
  - `InternalError` — unexpected failure (500)
- Each error class includes: code, message, HTTP status, and optional details

## Error Handling Patterns
- Catch errors at the boundary (API routes, message handlers) — not in business logic
- Use a global error handler middleware to convert errors to HTTP responses
- Business logic should throw typed errors — let the boundary handle them
- Never catch errors just to log and rethrow — let them propagate
- Never use empty catch blocks — always handle or propagate

## Logging
- Log all errors with: timestamp, request ID, error type, message, stack trace
- Log at appropriate levels: ERROR for unexpected failures, WARN for expected failures
- Never log sensitive data (passwords, tokens, PII)
- Include enough context to reproduce the issue
- Use structured logging (JSON format) for easy parsing

## User-Facing Errors
- Return clear, actionable error messages to users
- Never expose internal details (stack traces, database queries, file paths)
- Use error codes that clients can programmatically handle
- Include field-level errors for validation failures
- Provide suggestions when possible ("Did you mean...?")

## Async Error Handling
- Always handle promise rejections — use try/catch with async/await
- Set up unhandled rejection handlers as a safety net
- Use error boundaries in React for component-level failures
- Implement retry logic with exponential backoff for transient failures
- Set timeouts on all external calls (HTTP, database, message queues)

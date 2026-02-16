# Code Review Checklist

## Correctness
- [ ] Code does what the requirements specify
- [ ] Edge cases are handled (null, empty, max values, concurrent access)
- [ ] Error handling is correct and complete
- [ ] No off-by-one errors
- [ ] No race conditions in async code
- [ ] State mutations are intentional and correct

## Security
- [ ] No hardcoded secrets, API keys, or passwords
- [ ] All user input is validated and sanitized
- [ ] SQL uses parameterized queries (no string concatenation)
- [ ] Output is escaped to prevent XSS
- [ ] Authentication is required on protected endpoints
- [ ] Authorization checks verify resource ownership
- [ ] Sensitive data is not logged or exposed in errors

## Code Quality
- [ ] Functions are under 50 lines
- [ ] Files are under 300 lines
- [ ] No code duplication (DRY)
- [ ] Single Responsibility Principle followed
- [ ] Variable/function names are descriptive
- [ ] No unused imports, variables, or dead code
- [ ] No `any` types (TypeScript) or bare `except` (Python)

## Architecture
- [ ] Follows existing project patterns
- [ ] Appropriate abstraction level
- [ ] Dependencies flow in one direction
- [ ] No circular dependencies
- [ ] Proper separation of concerns

## Testing
- [ ] New code has corresponding tests
- [ ] Tests cover happy path, edge cases, and errors
- [ ] Tests are independent (no shared state)
- [ ] Mocking is appropriate (external deps, not internals)
- [ ] Test names are descriptive

## Performance
- [ ] No N+1 query patterns
- [ ] Large lists are paginated
- [ ] Expensive operations are cached or optimized
- [ ] No memory leaks (event listeners cleaned up)
- [ ] Async operations don't block

## Documentation
- [ ] JSDoc/docstrings on public interfaces
- [ ] Complex logic has explanatory comments
- [ ] API changes are documented
- [ ] Breaking changes are noted

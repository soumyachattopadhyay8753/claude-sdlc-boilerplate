# Testing Standards

## Coverage Requirements
- Minimum 80% line coverage for all new code
- Minimum 70% branch coverage for all new code
- Critical business logic must have 90%+ coverage
- Coverage must not decrease with new changes

## Test Structure
- Test files co-located with source: `module.test.ts` next to `module.ts`
- Or in a parallel test directory mirroring the source structure
- Group tests by feature/module, not by test type
- Use describe blocks to group related tests
- One assertion concept per test (multiple expect calls are fine if testing one concept)

## Test Naming
- Descriptive names: `should return 404 when user does not exist`
- NOT vague names: `test1`, `works correctly`, `handles error`
- Pattern: `should [expected behavior] when [condition]`
- Use the Given/When/Then pattern in test structure (Arrange/Act/Assert)

## Test Types

### Unit Tests (Required)
- Test individual functions, classes, and modules in isolation
- Mock all external dependencies (database, APIs, file system)
- Must be fast (< 100ms per test)
- Cover happy path, edge cases, and error scenarios
- Every utility function must have unit tests

### Integration Tests (Required for APIs)
- Test API endpoints with real middleware and validation
- Use test database or in-memory database
- Test full request/response cycle
- Cover authentication, authorization, validation, and business logic
- Test error responses and status codes

### E2E Tests (Required for Critical Flows)
- Test complete user workflows
- Cover the most critical business flows
- Use realistic test data
- Test across different states (new user, existing user, admin)

## Test Data
- Use factories or builders for test data — not hardcoded objects
- Test data should be realistic but not use real user data
- Create fixtures for complex data structures
- Clean up test data after each test (use beforeEach/afterEach)

## Mocking
- Mock external services (HTTP calls, email, payments)
- Mock time-dependent functions for deterministic tests
- Do NOT mock the module under test
- Do NOT mock internal implementation details — test behavior, not implementation
- Use dependency injection to make mocking easier

## Anti-Patterns to Avoid
- No test interdependence — each test must run independently
- No assertions in loops without clear failure messages
- No `sleep()` or fixed-time waits — use polling or event-based waits
- No testing private methods directly — test through public interface
- No ignoring flaky tests — fix them or remove them
- No snapshot tests for large objects — test specific properties instead

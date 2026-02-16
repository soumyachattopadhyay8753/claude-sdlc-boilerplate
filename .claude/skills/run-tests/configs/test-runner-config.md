# Test Runner Configuration

## Quality Gate Thresholds

| Metric | Threshold | Action on Failure |
|--------|-----------|-------------------|
| Test Pass Rate | 100% | Block pipeline |
| Line Coverage | 80% | Block pipeline |
| Branch Coverage | 70% | Warning |
| Function Coverage | 80% | Warning |
| Test Execution Time | < 5 min | Warning |

## Test Execution Order

1. **Unit tests** — fastest, run first
2. **Integration tests** — require setup, run second
3. **E2E tests** — slowest, run last

## Timeout Limits

- Unit test: 5 seconds per test
- Integration test: 30 seconds per test
- E2E test: 60 seconds per test
- Total suite: 5 minutes

## Retry Policy

- Flaky tests: retry once before marking as failed
- Network-dependent tests: retry up to 3 times
- If a test fails consistently, it's a real failure

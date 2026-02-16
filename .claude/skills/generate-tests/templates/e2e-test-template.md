# E2E Test Template

## Playwright / Cypress Style

```typescript
describe('Feature: [Feature Name]', () => {
  beforeEach(async () => {
    // Navigate to starting page
    // Set up test user / authentication
  });

  it('should complete [user flow] successfully', async () => {
    // Step 1: Navigate to page
    await page.goto('/path');

    // Step 2: Interact with elements
    await page.fill('[data-testid="input-field"]', 'test value');
    await page.click('[data-testid="submit-button"]');

    // Step 3: Wait for result
    await page.waitForSelector('[data-testid="success-message"]');

    // Step 4: Verify outcome
    const message = await page.textContent('[data-testid="success-message"]');
    expect(message).toContain('Success');
  });

  it('should show error when [failure condition]', async () => {
    await page.goto('/path');
    await page.fill('[data-testid="input-field"]', 'invalid');
    await page.click('[data-testid="submit-button"]');

    const error = await page.textContent('[data-testid="error-message"]');
    expect(error).toContain('Expected error text');
  });
});
```

## Guidelines

- Use `data-testid` attributes for element selection (not CSS classes)
- Test user-visible behavior, not implementation details
- Include setup and teardown for test data
- Test the most critical 20% of flows that cover 80% of usage
- Keep E2E tests focused — don't try to test everything end-to-end

# Review Comment Resolution Strategy

## For Critical Issues
1. Read the reviewer's concern carefully
2. Understand the impact they're worried about
3. Apply the fix following project patterns
4. If the suggestion conflicts with project rules, follow the rules and explain
5. Verify the fix addresses the concern

## For Warnings
1. Evaluate if the suggestion improves the code
2. Apply refactoring if it does
3. If you disagree with the suggestion, document why (but fix it anyway for consistency)

## For Suggestions
1. Apply if they improve readability or maintainability
2. Skip only if they would increase complexity without clear benefit
3. Always acknowledge the suggestion in the fix report

## Common Review Comment Types

| Comment | Fix Approach |
|---------|-------------|
| "Function too long" | Extract helper functions |
| "Missing error handling" | Add try/catch with typed errors |
| "No input validation" | Add schema validation at boundary |
| "Hardcoded value" | Extract to constant or config |
| "Missing tests" | Add tests for the identified gap |
| "Unclear naming" | Rename with descriptive names |
| "Code duplication" | Extract shared utility |

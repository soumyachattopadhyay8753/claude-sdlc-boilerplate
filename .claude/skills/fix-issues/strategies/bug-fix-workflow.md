# Bug Fix Workflow

## Step 1: Reproduce
- Read the failing test or error report
- Understand the expected vs actual behavior
- Identify the relevant code path

## Step 2: Diagnose
- Trace the execution path from input to failure point
- Identify the root cause (not just where it fails, but WHY)
- Check if this is a regression (was it working before?)

## Step 3: Fix
- Apply the minimal change that addresses the root cause
- Follow existing code patterns
- Add/update error handling if the bug was an unhandled case

## Step 4: Verify
- Run the failing test — it should now pass
- Run the full test suite — no regressions
- Run linter/type checker — no new issues

## Step 5: Prevent
- If the bug reveals a gap in tests, add a test for it
- If it reveals a pattern problem, document it in rules
- If it's a common mistake, add it to the review checklist

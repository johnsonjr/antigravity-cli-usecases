# 04 — Debugging & Testing Prompts

## Bug Isolation
```
I have a bug: [describe the bug].
Relevant files: @src/routes/auth.ts @src/services/user.ts @src/middleware/session.ts
Walk through every possible root cause, then tell me exactly where the bug is and how to fix it.
```

## Analyze a Stack Trace (One-Shot)
```bash
# Pipe a stack trace directly
cat error.log | agy -p "Analyze this stack trace, identify the root cause, and provide the fix."
```

## TDD — Write Tests First
```
I want to implement a rate-limiting middleware.
Requirements:
- 100 requests/minute per IP (sliding window)
- Returns 429 with Retry-After header
- Uses Redis for storage

Write the Jest tests FIRST, then implement the middleware to make them pass.
```

## Generate Unit Tests (Async Subagent)
```
/agent "Read @src/services/billing.ts and write a complete Jest test suite in src/__tests__/services/billing.test.ts. Test every exported function. Happy path + all error paths + edge cases. Mock all external deps. Run tests and fix failures."
```

## Generate Unit Tests (Interactive)
```
Read @src/services/billing.ts and write a complete Jest test suite.
- Every exported function tested
- Happy path + all error paths + edge cases
- Mock: external HTTP calls, database, timers
- Naming: "should [do X] when [condition Y]"
```

## Generate Integration Tests
```
Generate supertest integration tests for all routes in @src/routes/orders.ts.
Test: create, read, update, delete.
Include: auth headers, invalid inputs, missing fields, database state assertions.
```

## Increase Coverage (One-Shot Pipeline)
```bash
npm test -- --coverage 2>&1 | agy -p "Read this coverage report. For each file below 80%, generate the missing test cases and add them to the existing test files."
```

## Fix a Flaky Test
```
This test fails intermittently: @src/__tests__/orders.test.ts
Analyze the test and source. Identify flakiness root cause (timing? shared state? mock leaks?) and fix it.
```

## Monitor Subagent Test Generation
```
/agents
```

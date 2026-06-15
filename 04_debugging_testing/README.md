# 04 — Debugging & Testing

> **Skill Level:** Intermediate  
> **Best for:** Isolating bugs, generating test suites, TDD workflows, regression prevention

## When to Use This
- You have a failing test or a bug report and don't know where to start
- You need to generate unit or integration tests quickly
- You want to practice TDD with AI assistance
- You need to increase code coverage before a release

---

## Core Workflows

### 1. Bug Isolation

```
I have a bug: when a user logs in, they are immediately logged out.
Relevant files: @src/routes/auth.ts @src/middleware/session.ts @src/services/user.ts

Walk me through every possible cause, check the code, and tell me where the bug is and how to fix it.
```

---

### 2. Analyze a Stack Trace

```
I'm getting this error in production:
[paste stack trace here]

Analyze the stack trace, look at the relevant source files, and tell me:
1. The root cause
2. How to reproduce it locally
3. The fix
```

---

### 3. TDD Workflow — Tests First

```
I want to implement a rate limiter middleware.
Requirements:
- 100 requests per minute per IP address
- Returns 429 with Retry-After header when limit exceeded
- Uses Redis for storage
- Sliding window algorithm

Write the tests first (Jest), then implement the middleware to make them pass.
```

---

### 4. Generate Comprehensive Unit Tests (Background Subagent)

Dispatch test generation while you keep working:

```
/agent "Read @src/services/billing.ts and generate a complete Jest test suite in src/__tests__/services/billing.test.ts. Cover: happy path, all error paths, edge cases. Mock all external deps. Aim for 100% branch coverage. Run tests and fix any failures."
```

Monitor with:
```
/agents
```

---

### 5. Integration Test Generation

```
Generate supertest integration tests for all routes in @src/routes/orders.ts.
Use supertest + Jest.
Test: create, read, update, delete operations.
Include: auth token headers, invalid inputs, missing fields, and database state assertions.
```

---

### 6. Increase Code Coverage

```bash
# Run coverage, then let agy fill the gaps
npm test -- --coverage 2>&1 | agy -p "Read this coverage report. For each file below 80%, generate the missing tests and add them to the appropriate test files."
```

---

### 7. Debug a Flaky Test

```
This test fails intermittently: @src/__tests__/orders.test.ts
Look at the test and the source code it tests.
Identify why it might be flaky (timing? shared state? mocks?) and fix it.
```

---

## Tips
- Give agy the actual stack trace — it reads it like a human expert
- Use `agy -p "..."` to analyze logs or stack traces from stdin
- Use `/agent` for large test generation tasks (async, non-blocking)
- Ask agy to run `npm test` after each fix: "After editing each file, run npm test and fix any failures"

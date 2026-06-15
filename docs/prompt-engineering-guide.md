# Antigravity CLI — Prompt Engineering Guide

> How to write effective prompts that get the best results from `agy`

---

## The Golden Rules

### 1. Be Specific, Not Vague
❌ `"Fix the bug"`  
✅ `"Fix the bug where users can't log in after a password reset. The issue is in @src/routes/auth.ts and @src/services/user.ts"`

### 2. Provide Context with `@`
Always point agy to specific files instead of letting it guess:
```
# Less effective
"Update the user model to add a lastLoginAt field"

# More effective  
"Update @src/models/user.ts and @prisma/schema.prisma to add a lastLoginAt timestamp field. 
Follow the pattern used for createdAt and updatedAt."
```

### 3. Specify the Output Format
Tell agy exactly what you expect:
```
"Analyze this codebase and output:
1. A markdown table of all API endpoints
2. A Mermaid diagram of the database schema
3. A bulleted list of potential issues"
```

For scripting, use structured output:
```bash
agy -p "List all API endpoints with method, path, auth requirement" --output-format json
```

### 4. Use `/plan` Before Big Changes
For multi-file changes, always plan first:
```
/plan Migrate all callbacks to async/await in @src/services/
```
Review the plan, then approve execution.

### 5. Dispatch Long Tasks as Subagents
Don't lock your terminal on long tasks:
```
# Instead of blocking:
/agent "Refactor @src/routes/ to use the new middleware pattern. Run tests after each file. Report when done."

# Then monitor:
/agents
```

### 6. Ask for Iterative Verification
```
"Refactor @src/services/payment.ts to use the new Stripe SDK.
After each change, run `npm test`. If tests fail, fix them before proceeding."
```

### 7. Inspect Your Context First
Before a complex session, verify what agy sees:
```bash
agy inspect
```
This shows loaded GEMINI.md files, plugins, hooks, and MCP servers.

---

## Prompt Templates by Task Type

### Exploration Template
```
I'm new to this codebase. Help me understand:
1. What does this project do? (read @README.md and @package.json)
2. What is the main entry point?
3. How is [FEATURE] implemented? Trace from [ENTRY POINT].
4. What are the key dependencies and why are they used?
```

### Code Generation Template
```
Implement [FEATURE NAME].

Requirements:
- [Requirement 1]
- [Requirement 2]

Follow the patterns in @[reference file].
Use the same error handling approach as @[existing similar file].
After implementing, generate tests in the same style as @[existing test file].
```

### Bug Fix Template
```
I have a bug: [DESCRIBE THE BUG]

Steps to reproduce:
1. [Step 1]
2. [Step 2]

Expected: [What should happen]
Actual: [What actually happens]

Relevant files: @[file1] @[file2]
Error output: [paste error if any]

Diagnose the root cause and fix it. Then add a test that would have caught this bug.
```

### Code Review Template
```bash
git diff --staged | agy -p "
Review this diff for:
1. Correctness — any logic errors?
2. Security — any vulnerabilities?
3. Performance — any obvious bottlenecks?
4. Code quality — naming, readability, DRY violations?
5. Test coverage — are edge cases tested?

Rate each: ✅ Good / ⚠️ Minor Issues / ❌ Needs Work
End with: APPROVE / APPROVE WITH COMMENTS / REQUEST CHANGES
"
```

### Refactoring Template
```
/plan Refactor @[files/directory] to [GOAL].

Constraints:
- Do NOT change any public APIs or interfaces
- Do NOT change test files (unless tests are wrong)
- After each file change, run [TEST COMMAND] and fix any failures
- If a change would break something irreversibly, stop and ask me

Success criteria: [HOW TO KNOW IT'S DONE]
```

### Async Subagent Template
```
/agent "[DETAILED TASK DESCRIPTION]

Steps:
1. [Step 1]
2. [Step 2]
3. Run tests and fix failures

Save output to [output file].
Report when done."
```

---

## Context Management Tips

### Use GEMINI.md Effectively
Put your conventions in `GEMINI.md` so you don't repeat them in every prompt:
```markdown
# GEMINI.md
- All new functions must have TypeScript types
- All async functions must use try/catch with the `handleError` utility
- Run `npm test` after every code change
```

### Verify with `agy inspect`
Always run `agy inspect` if agy isn't following your rules — confirm which GEMINI.md files are actually loaded.

### Use Skills for Repeated Prompts
If you find yourself writing the same prompt repeatedly, turn it into a Skill:
```
Create a Skill file (.agents/skills/my-workflow.md) that encapsulates this workflow:
[your repeated prompt]
```

---

## Advanced Techniques

### Chain of Thought Prompting
```
"Think through this problem step by step before writing any code:
1. What is the root cause of this bug?
2. What are the possible fixes?
3. Which fix is safest given our codebase constraints?
4. Now implement the chosen fix."
```

### Role Assignment
```
"Act as a senior security engineer. Review @src/routes/payments.ts 
with the mindset of an attacker. What would you exploit?"
```

### Constrained Generation
```
"Generate a Redis caching layer for @src/services/user.ts.
Constraints:
- Must be backwards compatible (no API changes)
- Cache TTL: 5 minutes
- Must invalidate cache on user update
- Max 50 lines of code added
- Use the existing redis client in @src/lib/redis.ts"
```

### Pipeline with JSON Output
```bash
# Stage 1: get structured analysis
ISSUES=$(agy -p "Analyze @src/ and list the top 5 tech debt items as JSON" --output-format json)

# Stage 2: create fix plan
PLAN=$(echo "$ISSUES" | agy -p "Create a prioritized fix plan from these issues. Output JSON." --output-format json)

# Stage 3: execute
echo "$PLAN" | agy -p "Execute this plan. Run tests after each fix."
```

---

## Common Mistakes to Avoid

| Mistake | Better Approach |
|---------|----------------|
| `"Fix everything"` | `"Fix the null pointer error on line 42 of @src/auth.ts"` |
| `"Make it faster"` | `"The /api/users endpoint takes 3s. Profile it and optimize."` |
| `"Rewrite this"` | `"Refactor this to be more readable. Keep all behavior identical."` |
| No file context | Always use `@file.ts` to point at relevant files |
| No success criteria | Always say "I'll know it's done when [X]" |
| Blocking on long tasks | Use `/agent` for tasks > 5 minutes |
| Polling agent status | Just check `/agents` — don't loop |

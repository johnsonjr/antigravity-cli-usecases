# 09 — Multi-Agent Workflows

> **Skill Level:** Advanced  
> **Best for:** Complex tasks that benefit from parallel agents, long-running tasks, orchestration patterns

## Antigravity CLI's Key Differentiator: Native Async Agents

Antigravity CLI was built specifically for **asynchronous multi-agent workflows**. Unlike Gemini CLI where you had to background processes manually with `&`, `agy` has **first-class support** for dispatching and monitoring subagents.

---

## Core Commands

```bash
# Dispatch a task to a background subagent (non-blocking)
/agent "your task description here"

# Monitor all active agents
/agents

# Keyboard shortcut: approve tool usage instantly
Ctrl+K
```

---

## Pattern 1: Dispatch & Continue Working

The simplest pattern — start a long task and keep working:

```
# In agy TUI session:
/agent "Refactor all 200 route handlers in @src/routes/ to use async/await. Run npm test after each file. Fix failures before continuing. Report summary when done."
```

Then check progress anytime:
```
/agents
```

---

## Pattern 2: Parallel Workers

Dispatch multiple independent tasks simultaneously:

```
/agent "Generate Jest tests for @src/auth.ts. Save to src/__tests__/auth.test.ts. Run tests and fix failures."

/agent "Generate Jest tests for @src/billing.ts. Save to src/__tests__/billing.test.ts. Run tests and fix failures."

/agent "Generate Jest tests for @src/orders.ts. Save to src/__tests__/orders.test.ts. Run tests and fix failures."
```

Monitor all three in parallel:
```
/agents
```

---

## Pattern 3: Orchestrated Feature Development

One orchestrating prompt coordinates the full workflow:

```
Implement Stripe payment integration end-to-end.
Use parallel subagents:

Dispatch these three agents simultaneously:
/agent "Fetch Stripe API docs for PaymentIntents and webhooks. Summarize key APIs and save to docs/stripe-research.md"
/agent "Implement @src/services/stripe.ts using the Stripe Node.js SDK for PaymentIntents, refunds, and webhooks"
/agent "Write comprehensive tests for the Stripe service including mocked webhook payloads"

After all three complete (/agents), coordinate their outputs:
- Review stripe-research.md against the implementation
- Run all tests
- Fix any failures
- Generate a final implementation summary
```

---

## Pattern 4: Sequential Pipeline (Shell)

Agents pass structured data to the next stage using `--output-format json`:

```bash
#!/bin/bash
# pipeline.sh — Async analysis pipeline

# Stage 1: Identify bottlenecks
BOTTLENECKS=$(agy -p "Analyze @src/ and identify the top 5 performance bottlenecks. Output JSON array." --output-format json)

# Stage 2: Create fix plan
PLAN=$(echo "$BOTTLENECKS" | agy -p "Given these bottlenecks, create a prioritized optimization plan. Output JSON." --output-format json)

# Stage 3: Execute
echo "$PLAN" | agy -p "Execute this optimization plan. Run npm test after each change. Fix any failures."
```

---

## Pattern 5: Two-Phase Generate → Review Loop

```
Use a two-phase approach for the new caching layer:

Phase 1 (Generator): Write a Redis caching layer for @src/services/user.ts
Phase 2 (Reviewer): Review the generated code for correctness, thread safety, and edge cases

If Phase 2 finds issues, return to Phase 1 with specific feedback.
Iterate until Phase 2 approves, then commit.
```

---

## Pattern 6: Codebase Migration (Orchestrated Subagents)

```
/plan Migrate this entire codebase from JavaScript to TypeScript.

Orchestrate like this:
1. Analyze all .js files, categorize: simple / medium / complex
2. Dispatch parallel agents for simple files (auto-migrate)
3. Dispatch sequential agents for medium files (migrate + flag for review)
4. For complex files: generate migration plan only, no auto-edit
5. After each batch: run `npx tsc --noEmit` and fix errors
6. Generate a migration report: migrated / flagged / manual counts
```

---

## Tips
- Use `/agent` for all long-running tasks — it's **non-blocking** by design
- Use `/agents` to monitor multiple parallel tasks
- Use `--output-format json` to pipe structured data between pipeline stages
- Set `Ctrl+K` to instantly approve tool usage for faster agent execution
- Advanced multi-agent orchestration may require an **Ultra Plan** tier

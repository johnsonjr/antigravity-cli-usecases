# 09 — Multi-Agent Workflows Prompts

## Dispatch a Single Background Agent
```
/agent "Generate Jest tests for all service files in @src/services/. Run tests and fix failures. Report when done."
```

## Monitor All Active Agents
```
/agents
```

## Parallel Test Generation (3 agents simultaneously)
```
/agent "Generate Jest tests for @src/auth.ts → src/__tests__/auth.test.ts. Run and fix failures."

/agent "Generate Jest tests for @src/billing.ts → src/__tests__/billing.test.ts. Run and fix failures."

/agent "Generate Jest tests for @src/orders.ts → src/__tests__/orders.test.ts. Run and fix failures."
```
Then monitor: `/agents`

## Full Feature Implementation (Parallel Agents)
```
Implement Stripe payment integration end-to-end using parallel subagents:

/agent "Research: Fetch Stripe API docs for PaymentIntents + webhooks. Save summary to docs/stripe-research.md"
/agent "Backend: Implement @src/services/stripe.ts for PaymentIntents, refunds, webhooks"
/agent "Tests: Write comprehensive tests for the Stripe service with mocked webhook payloads"

After all agents complete, orchestrate their outputs: review docs against implementation, run all tests, fix failures, generate final summary.
```

## Sequential Pipeline with JSON Output
```bash
# Stage 1: Identify bottlenecks
BOTTLENECKS=$(agy -p "Analyze @src/ for top 5 performance bottlenecks. Output JSON array." --output-format json)

# Stage 2: Create plan
PLAN=$(echo "$BOTTLENECKS" | agy -p "Create prioritized optimization plan. Output JSON." --output-format json)

# Stage 3: Execute
echo "$PLAN" | agy -p "Execute this optimization plan. Run npm test after each change. Fix failures."
```

## Codebase Migration (Orchestrated)
```
/plan Migrate this codebase from JavaScript to TypeScript.

Orchestrate:
1. Analyze all .js files: categorize simple/medium/complex
2. Parallel agents for simple files (auto-migrate)
3. Sequential agents for medium files (migrate + flag)
4. Complex files: plan only, no auto-edit
5. After each batch: npx tsc --noEmit, fix errors
6. Final report: migrated / flagged / manual counts
```

## Two-Phase Generate → Review Loop
```
Use a two-phase approach for the new caching layer:

Phase 1 (Generator): Write Redis caching layer for @src/services/user.ts
Phase 2 (Reviewer): Review for correctness, thread safety, and edge cases

If Phase 2 finds issues, loop back to Phase 1 with feedback.
Iterate until approved.
```

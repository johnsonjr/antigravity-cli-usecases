# 14 — GEMINI.md Templates Prompts

## Generate a GEMINI.md for Your Project
```
/init
```
> agy analyzes your codebase and auto-generates a customized GEMINI.md.

## Verify It's Being Loaded
```bash
agy inspect
```
> Confirms which GEMINI.md files, plugins, hooks, and MCP servers are active.

## Customize After `/init`
```
Read the GEMINI.md you just generated and add:
1. Test command: npm test
2. Lint command: npm run lint
3. Rule: always run tests after any code change
4. Rule: never use any TypeScript types
5. Rule: all new functions must have JSDoc comments
```

## Validate Your GEMINI.md
```
Read @GEMINI.md and tell me:
1. Is it clear and specific enough for an AI agent to follow?
2. Are there ambiguous or contradictory rules?
3. What important project context is missing?
4. Suggest improvements.
```

## Create a Global GEMINI.md
```
Create a global GEMINI.md for ~/.gemini/GEMINI.md that applies to all projects:
- My preferred code style (explicit over implicit, full TypeScript types)
- Always explain the plan before making changes
- Always run tests after code changes
- Never hardcode secrets or API keys
- Use conventional commit format
```

## Team Onboarding Template
```
Read this codebase and generate a GEMINI.md that helps a new AI agent (or new developer) understand:
1. What this project does
2. Architecture and key modules
3. All coding conventions used
4. How to run, test, and deploy
5. What NOT to do (based on patterns being avoided)
```

## Per-Directory GEMINI.md
```
Generate a GEMINI.md for @src/payments/ specifically:
- Payment security requirements
- PCI DSS considerations
- Which external APIs this module calls
- Critical business rules for payment processing
- Testing requirements for financial code
```

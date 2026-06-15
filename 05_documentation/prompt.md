# 05 — Documentation Prompts

## Add JSDoc to a Module (Async Subagent)
```
/agent "Add comprehensive JSDoc to every exported function in @src/services/. Include @description, @param, @returns, @throws, @example. Don't change implementation. Report when done."
```

## Add JSDoc (Interactive)
```
Add comprehensive JSDoc comments to every exported function and class in @src/services/.
For each function:
- @description
- @param — all parameters with types and descriptions
- @returns
- @throws — all possible errors
- @example — one usage example
```

## Generate a README (One-Shot)
```bash
agy -p "Generate a complete professional README.md for this project including: description, features, tech stack with badges, installation, env vars table, usage examples, contributing, license." > README.md
```

## Generate a README (Interactive)
```
Read this entire codebase and generate a complete, professional README.md:
- Project name and one-line description
- Feature list with emoji icons
- Tech stack with shield.io badges
- Prerequisites, installation, configuration
- Usage examples with code blocks
- API reference table (if applicable)
- Contributing guidelines, license
```

## Generate OpenAPI Spec
```
Read all route handlers in @src/routes/ and generate a complete OpenAPI 3.0 spec.
Include: all endpoints, HTTP methods, request/response schemas, auth requirements, error codes.
Save to docs/api.yaml
```

## Write an ADR
```
Write an Architecture Decision Record for our decision to [YOUR DECISION].
Context: [brief context]
Use the standard format: Title, Status, Context, Decision, Consequences.
Save to docs/adr/000X-short-title.md
```

## Generate CHANGELOG (One-Shot)
```bash
git log --oneline v1.0.0..HEAD | agy -p "Generate a CHANGELOG.md entry using Keep a Changelog format: Added, Changed, Deprecated, Removed, Fixed, Security. Write user-facing descriptions."
```

## Document Environment Variables (One-Shot)
```bash
agy -p "Scan @src/ for all process.env.* references. Generate a .env.example with descriptions, example values, grouped by category." > .env.example
```

## CI/CD: Bulk JSDoc on Modified Files
```bash
git diff --name-only origin/main...HEAD | grep '\.ts$' | while read f; do
  agy -p "Add JSDoc to all exported functions in @$f. Do not change any implementation."
done
```

# 05 — Documentation Generation

> **Skill Level:** Intermediate  
> **Best for:** JSDoc/TSDoc, README files, Architecture Decision Records, API docs, changelogs

## When to Use This
- Your codebase lacks inline documentation
- You need to generate or update a README for a project
- You want to produce API documentation from code
- You need to write Architecture Decision Records (ADRs)
- Preparing a changelog for a release

---

## Core Workflows

### 1. Generate JSDoc / TSDoc Comments (Background Subagent)

Ideal for documenting entire directories — dispatch and continue working:

```
/agent "Add comprehensive JSDoc comments to every exported function and class in @src/services/. For each function include: @description, @param (all params with types), @returns, @throws, @example. Do not change any implementation. Report when done."
```

---

### 2. Generate or Rewrite a README

```
Read the entire codebase and generate a professional README.md including:
- Project name and one-line description
- Features list
- Tech stack with badges
- Installation instructions
- Configuration (environment variables from @.env.example)
- Usage examples
- API reference (if applicable)
- Contributing guidelines
- License
```

Or one-shot:
```bash
agy -p "Generate a complete professional README.md for this project." > README.md
```

---

### 3. Generate API Documentation (OpenAPI)

```
Read all route handlers in @src/routes/ and generate OpenAPI 3.0 documentation.
Include: endpoints, HTTP methods, request/response schemas, authentication requirements, and error codes.
Output as docs/api.yaml
```

---

### 4. Write an Architecture Decision Record (ADR)

```
Write an Architecture Decision Record for our decision to use PostgreSQL instead of MongoDB.
Use the standard ADR format: Title, Status, Context, Decision, Consequences.
Save to docs/adr/0001-database-choice.md
```

---

### 5. Generate a CHANGELOG

```bash
git log --oneline v1.2.0..HEAD | agy -p "Generate a CHANGELOG.md entry from these commits using Keep a Changelog format: Added, Changed, Deprecated, Removed, Fixed, Security."
```

---

### 6. Document Environment Variables

```bash
agy -p "Scan @src/ and find all process.env.* usages. Generate a .env.example with descriptions, example values, and groupings (Database, Auth, External APIs)." > .env.example
```

---

## CI/CD Documentation Automation

```bash
# Add JSDoc to all TypeScript files modified in this PR
git diff --name-only origin/main...HEAD | grep '\.ts$' | while read f; do
  agy -p "Add comprehensive JSDoc to all exported functions in @$f. Do not change implementation."
done
```

---

## Tips
- Use `/agent` to document entire directories without blocking your terminal
- For large codebases, dispatch documentation as a background subagent while you write code
- Ask agy to verify doc accuracy against existing tests

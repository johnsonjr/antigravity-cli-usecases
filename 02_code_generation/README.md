# 02 — Code Generation

> **Skill Level:** Beginner–Intermediate  
> **Best for:** Scaffolding new projects, generating boilerplate, API clients, data models

## When to Use This
- Starting a new feature from scratch
- Generating repetitive boilerplate (CRUD endpoints, config files, etc.)
- Creating type definitions from existing JSON schemas or API specs
- Scaffolding entire new projects

---

## Core Workflows

### 1. Scaffold a New Feature

```
/plan Add a user preferences API endpoint to this Express app.
It should:
- GET /api/v1/users/:id/preferences
- PUT /api/v1/users/:id/preferences
- Use the existing middleware in @src/middleware/auth.ts
- Follow the pattern in @src/routes/profile.ts
- Include input validation with zod
```

Or dispatch as a **background subagent** while you continue working:
```
/agent "Add a user preferences API following the pattern in @src/routes/profile.ts. Include GET and PUT endpoints, auth middleware, and zod validation. Run tests when done."
```

---

### 2. Generate a REST API Client

```
Read the OpenAPI spec at @docs/api-spec.yaml and generate a fully typed TypeScript client using fetch.
Include error handling and retry logic.
```

---

### 3. Generate Data Models from JSON

```
Here is a sample JSON response from our API:

{
  "user": { "id": 1, "name": "Alice", "email": "alice@example.com", "role": "admin" },
  "session": { "token": "abc123", "expiresAt": "2025-01-01T00:00:00Z" }
}

Generate TypeScript interfaces and a Zod schema for this structure.
```

---

### 4. Scaffold a New Project

```
Create a new Node.js + TypeScript project with:
- Express for the HTTP layer
- Prisma for the database ORM
- Zod for input validation
- Jest for testing
- ESLint + Prettier for code quality
Include: package.json, tsconfig.json, .eslintrc, and a starter src/index.ts
```

---

### 5. Generate Tests for Existing Code

```
Read @src/services/payment.ts and generate comprehensive unit tests using Jest.
Cover: happy path, edge cases, and all error conditions.
Mock external dependencies.
```

---

### 6. Bulk Boilerplate from Pattern

```
I have a route handler at @src/routes/users.ts as the canonical pattern.
Generate identical route handlers for:
- Products (/api/v1/products)
- Orders (/api/v1/orders)
- Invoices (/api/v1/invoices)
Follow the exact same structure, error handling, and middleware usage.
```

---

### 7. One-Shot Generation (Non-Interactive)

```bash
# Generate a Dockerfile from command line
agy -p "Generate a production-ready multi-stage Dockerfile for this Node.js app. Read @package.json for context."

# Pipe JSON schema and generate types
cat schema.json | agy -p "Generate TypeScript interfaces and a Zod schema from this JSON Schema"

# Generate and save directly
agy -p "Generate a .env.example for this project. Read @src/ for all process.env.* references." > .env.example
```

---

## Tips
- Always reference existing patterns with `@` so agy follows your conventions
- Use `/plan` to review the approach before the agent writes code
- Use `/agent` to dispatch long scaffolding tasks to a **background subagent**
- Monitor running generation tasks with `/agents` in the TUI

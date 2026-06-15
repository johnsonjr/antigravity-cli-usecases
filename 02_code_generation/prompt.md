# 02 — Code Generation Prompts

## Scaffold a New Feature
```
/plan Add a user preferences API to this Express app.
Routes:
- GET /api/v1/users/:id/preferences
- PUT /api/v1/users/:id/preferences
Follow the pattern in @src/routes/users.ts.
Include: input validation (Zod), error handling, and unit tests.
```

## Dispatch as Background Subagent
```
/agent "Scaffold CRUD routes for Products, Orders, and Invoices following the pattern in @src/routes/users.ts. Run tests after each. Report results when done."
```

## Generate Boilerplate from a Pattern
```
I have a complete CRUD route at @src/routes/users.ts.
Generate identical routes for:
- Products (/api/v1/products)
- Orders (/api/v1/orders)
Follow the exact same structure: middleware, error handling, validation.
```

## TypeScript Types from JSON
```
Generate TypeScript interfaces and a Zod schema for this API response:
{
  "user": { "id": 1, "name": "Alice", "email": "alice@example.com" },
  "meta": { "requestId": "abc-123", "timestamp": "2025-01-01T00:00:00Z" }
}
```

## REST API Client
```
Read @docs/openapi.yaml and generate a fully typed TypeScript API client using fetch.
Include: error handling, TypeScript generics, retry logic on 429/503.
```

## New Project Scaffold
```
Scaffold a Node.js + TypeScript project from scratch:
- Express HTTP server
- Prisma ORM with PostgreSQL
- Zod validation
- Jest testing
- ESLint + Prettier

Create: package.json, tsconfig.json, .eslintrc.json, src/index.ts, src/app.ts
```

## Generate Tests for Existing Code
```
Read @src/services/payment.ts and generate Jest unit tests.
Cover: happy path, all error paths, edge cases (null, empty, boundary values).
Mock all external dependencies.
Aim for 100% branch coverage.
```

## One-Shot (Non-Interactive) Generation
```bash
# Generate a Dockerfile
agy -p "Generate a production-ready multi-stage Dockerfile for this Node.js app."

# Generate env example file
agy -p "Scan @src/ for all process.env.* usages and generate a .env.example with descriptions." > .env.example

# Generate types from JSON schema
cat schema.json | agy -p "Generate TypeScript interfaces and Zod schema from this JSON Schema"
```

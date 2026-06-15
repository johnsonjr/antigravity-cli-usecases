# 14 — GEMINI.md Templates

> **Skill Level:** All Levels  
> **Best for:** Project configuration, AI context management, team standardization

## What is GEMINI.md?
`GEMINI.md` is the context file used by **both Gemini CLI and Antigravity CLI** (`agy`). It provides persistent, project-specific instructions to the AI agent — coding conventions, architecture, team rules — so you don't repeat them in every prompt.

> **Good news:** `GEMINI.md` is fully compatible with Antigravity CLI. No migration needed.

---

## Context Loading Hierarchy

```
1. ~/.gemini/GEMINI.md          ← Global (all projects)
2. <project>/GEMINI.md          ← Project root
3. <subdirectory>/GEMINI.md     ← Directory-specific (auto-discovered)
```

> **Tip:** Run `agy inspect` to verify which GEMINI.md files are being loaded for your current session.

---

## Template 1: Node.js / TypeScript Project

```markdown
# Project: MyApp

## Overview
REST API with Express.js + TypeScript + PostgreSQL.

## Tech Stack
- Runtime: Node.js 20, TypeScript 5
- Framework: Express.js
- Database: PostgreSQL via Prisma ORM
- Testing: Jest + Supertest
- Validation: Zod
- Auth: JWT (access + refresh tokens)

## Directory Structure
- src/routes/ — HTTP route handlers (thin, delegate to services)
- src/services/ — Business logic
- src/middleware/ — Express middleware
- src/models/ — Prisma models and types
- src/__tests__/ — Test files (mirror src/ structure)

## Coding Standards
- All functions must be async/await (no callbacks)
- All exported functions must have TypeScript types (no any)
- All route handlers must use the error handling middleware
- No direct database calls in route handlers — always go through services

## Test Requirements
- Run tests: npm test
- Coverage threshold: 80%
- Every new service function must have unit tests
- Every new route must have integration tests

## Commands
- npm run dev — Start development server
- npm test — Run tests
- npm run lint — Run ESLint
- npx prisma migrate dev — Run migrations

## Do NOT
- Add console.log to production code (use the logger utility)
- Use any TypeScript types
- Commit .env files
```

---

## Template 2: Python / FastAPI Project

```markdown
# Project: DataAPI

## Overview
ML serving API built with FastAPI + Python 3.11.

## Tech Stack
- Framework: FastAPI
- ML: scikit-learn, pandas, numpy
- Database: SQLAlchemy + PostgreSQL
- Testing: pytest
- Packaging: Poetry

## Coding Standards
- Type hints on ALL functions
- Docstrings required for all public functions (Google style)
- Pydantic v2 models for all request/response schemas
- Follow PEP 8 (enforced by ruff)

## Commands
- poetry run uvicorn app.main:app --reload
- poetry run pytest
- poetry run ruff check .
- alembic upgrade head

## Do NOT
- Load ML models on every request (use module-level singletons)
- Return raw SQLAlchemy objects from endpoints
- Catch bare Exception — be specific
```

---

## Template 3: Next.js Project

```markdown
# Project: WebApp

## Overview
Next.js 14 web app with TypeScript, Tailwind CSS, and Supabase.

## Tech Stack
- Framework: Next.js 14 (App Router)
- Language: TypeScript
- Styling: Tailwind CSS
- Database/Auth: Supabase
- State: Zustand
- Testing: Vitest + React Testing Library

## File Conventions
- Components: PascalCase (UserProfile.tsx)
- Routes: app/(auth)/login/page.tsx pattern
- Server components by default; 'use client' only when needed

## Performance Rules
- Images: always use next/image
- Fonts: always use next/font
- No waterfalls — fetch data in parallel where possible

## Commands
- npm run dev — Dev server (localhost:3000)
- npm test — Run Vitest
- npm run build — Production build
```

---

## Global GEMINI.md (`~/.gemini/GEMINI.md`)

```markdown
# Global Antigravity CLI Configuration

## My Preferences
- Always explain your plan before making changes
- Ask for confirmation before deleting files
- Always run tests after making code changes
- Use conventional commit format for suggested commits

## Code Style (All Projects)
- Prefer explicit over implicit
- Add error handling to all async operations
- Never use any in TypeScript

## Security Rules
- Never suggest hardcoded secrets or API keys
- Always use environment variables for configuration
- Flag any potential security issues you notice
```

---

## Generate Your Own with `/init`
```
/init
```
agy analyzes your codebase and generates a customized `GEMINI.md` automatically.

## Verify Context is Loaded
```bash
agy inspect
```
Check which GEMINI.md files, plugins, hooks, and MCP servers are active in your session.

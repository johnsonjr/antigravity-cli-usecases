# 01 — Codebase Exploration Prompts

## High-Level Architecture Overview
```
Explore this repository and give me:
1. A high-level architecture description (2-3 paragraphs)
2. The main entry point(s)
3. How data flows from the API layer to the database
4. A table of all major modules and their responsibilities
```

## One-Shot Mode
```bash
agy -p "Analyze this repo and produce a Markdown architecture overview with a module responsibility table."
```

## Generate a Mermaid Architecture Diagram
```
Analyze this codebase and generate a Mermaid diagram showing:
- All major modules as nodes
- Import/dependency relationships as edges
- Frontend and backend layers grouped separately
```

## Feature Flow Tracing
```
Explain how user authentication works in this app.
Start with @src/routes/auth.ts and trace the complete flow through middleware, service layer, and database.
Show each step with the relevant code snippet.
```

## Dependency Mapping
```
Which files import from @src/utils/logger.ts?
Map all direct and transitive dependents of this module.
Would renaming or removing it break anything?
```

## Pre-Work Risk Assessment
```
Before I start working on this codebase, give me a risk assessment:
- Which files have the most complex logic?
- Are there any circular dependencies?
- Which modules are most tightly coupled?
- What are the most fragile parts of the system?
```

## Explore an Unfamiliar File
```
Explain @src/lib/eventBus.ts to me in detail:
- What design pattern does it implement?
- What events does it emit?
- Who listens to those events?
- What could go wrong if this module fails?
```

## Dispatch as a Background Subagent
```
/agent "Map the full authentication system in this repo and save findings to docs/auth-map.md"
```

## Inspect Your Context First
```bash
# Confirm agy has loaded the right GEMINI.md and plugins before exploring
agy inspect
```

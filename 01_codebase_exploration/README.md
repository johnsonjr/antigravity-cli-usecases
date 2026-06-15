# 01 — Codebase Exploration

> **Skill Level:** Beginner  
> **Best for:** Onboarding to new repos, architectural reviews, understanding legacy code

## When to Use This
- You just cloned an unfamiliar repository
- You need to understand a large codebase quickly
- You want to generate architecture diagrams or documentation from code
- You're doing a code audit before making changes

---

## Core Workflows

### 1. High-Level Architecture Overview

```bash
# Interactive session
agy
```
Then prompt:
```
Explore this repository and give me:
1. A high-level architecture description
2. The main entry points
3. How data flows from the API layer to the database
4. A list of all major modules and their responsibilities
```

Or in one-shot mode:
```bash
agy -p "Explore this repo. Describe the architecture, main entry points, and module responsibilities as a Markdown report."
```

---

### 2. Understand a Specific Feature
Use `@` to focus the agent on specific files:

```
Explain how user authentication works in this app.
Start with @src/routes/auth.ts and trace the flow through @src/middleware/auth.ts and @src/models/user.ts
```

---

### 3. Dependency Mapping

```
Which files import from @src/utils/logger.ts?
Map all direct and transitive dependencies of this module.
Would renaming or removing it break anything?
```

---

### 4. Generate an Architecture Diagram (Mermaid)

```
Analyze this codebase and generate a Mermaid diagram showing:
- All major modules as nodes
- Import/dependency relationships as edges
- Group frontend and backend layers separately
```

---

### 5. Risk Assessment Before Starting Work

```
Before I start working on this codebase, give me a risk assessment:
- Which files have the highest cyclomatic complexity?
- Are there any circular dependencies?
- Which modules are most tightly coupled?
- What are the most fragile parts of the system?
```

---

### 6. Generate a Developer Onboarding Doc

```bash
agy -p "
Generate a developer onboarding guide for this project:
- What the project does (1 paragraph)
- How to get it running locally
- The 5 most important files to understand first
- Key architectural decisions
- Common gotchas or things to watch out for
Save to docs/onboarding.md
"
```

---

## Tips
- Use `/inspect` to verify what context files and plugins are loaded before a deep exploration
- Prefix file mentions with `@` to force them into context
- Ask for Mermaid diagrams — agy can generate them directly
- Dispatch exploration as a **background subagent** while you work on something else: `/agent "Map the full authentication system in this repo and save findings to docs/auth-map.md"`

# 03 — Code Review & Refactoring

> **Skill Level:** Intermediate  
> **Best for:** PR reviews, technical debt reduction, large-scale refactors, enforcing standards

## When to Use This
- Before merging a pull request
- During sprint cleanup / tech debt sprints
- Migrating from one library/pattern to another across many files
- Enforcing a new coding standard across the entire codebase

---

## Core Workflows

### 1. Automated PR Code Review

```bash
# Review staged changes
git diff --staged | agy -p "Review this diff for bugs, security issues, performance, and code quality. Format as structured Markdown."

# Review full branch diff vs main
git diff main...HEAD | agy -p "Review this PR diff and provide structured feedback with severity ratings."

# With JSON output for CI tooling
git diff main...HEAD | agy -p "Review this diff. Output findings as JSON with severity, file, line, description." --output-format json
```

---

### 2. Security-Focused Review

```
Audit @src/routes/ for security vulnerabilities:
- SQL injection risks
- Missing authentication/authorization checks
- Insecure direct object references (IDOR)
- Missing input sanitization
- Exposed sensitive data in responses
Provide a severity rating (CRITICAL / HIGH / MEDIUM / LOW) for each finding.
```

---

### 3. Large-Scale Refactoring (Background Subagent)

Use Antigravity CLI's async subagent feature for long refactors — no terminal lock-up:

```
/agent "Refactor all files in @src/services/ to replace callbacks with async/await. Do it file by file, run npm test after each file, and fix any failures before moving on. Report a summary when done."
```

Monitor progress:
```
/agents
```

---

### 4. Library/API Migration

```
Migrate all HTTP requests in @src/ from the `axios` library to the native `fetch` API.
- Preserve all error handling behavior
- Maintain TypeScript types
- Update imports
- Do NOT change any business logic
Run npm test after each file.
```

---

### 5. Enforce Code Standards

```
Review @src/ against our coding standards (read @GEMINI.md for rules).
List all violations with file:line references and the corrected code.
```

---

### 6. Dead Code Detection

```
Identify all unused exports, functions, and variables in @src/.
For each one, explain why it appears unused and whether it's safe to delete.
```

---

## Tips
- Pipe `git diff` to `agy -p` for fast automated PR reviews
- Use `/agent` for large refactors — they run **asynchronously** in the background
- Use `--output-format json` when piping review results into other tools (e.g., GitHub comment bots)
- Watch active refactoring agents with `/agents`

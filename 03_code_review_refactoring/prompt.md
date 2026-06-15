# 03 — Code Review & Refactoring Prompts

## Automated Code Review (Staged Changes)
```bash
# Review staged changes
git diff --staged | agy -p "Review this diff for: logic errors, security vulnerabilities, performance issues, code quality. Rate each: ✅ Good / ⚠️ Minor / ❌ Needs Fix. End with APPROVE / APPROVE WITH COMMENTS / REQUEST CHANGES."

# JSON output for CI tooling
git diff --staged | agy -p "Review this diff. Output JSON array with: {severity, file, line, category, description, fix}" --output-format json
```

## PR Branch Review
```bash
git diff main...HEAD | agy -p "Review this PR diff with structured Markdown feedback and severity ratings."
```

## Security-Focused Review
```
Audit @src/routes/ for OWASP Top 10 vulnerabilities.
For each finding:
- File and line number
- Severity: CRITICAL / HIGH / MEDIUM / LOW
- Description of the risk
- The fix
```

## Large-Scale Refactor (Async Subagent)
```
/agent "Migrate all callback-style functions in @src/services/ to async/await. File by file. Run npm test after each. Fix failures before continuing. Report summary when done."
```

## Monitor Subagent Progress
```
/agents
```

## Eliminate `any` Types
```
Find all uses of TypeScript `any` in @src/ and replace them with proper types.
List each occurrence first, then fix one by one.
Run `npx tsc --noEmit` after each batch.
```

## Dead Code Removal
```
Identify all unused functions, variables, and exports in @src/.
For each: why it appears unused, risk level to delete, and ask for confirmation before removing.
```

## Library Migration
```
Migrate all HTTP requests in @src/ from `axios` to native `fetch`.
Preserve: all error handling, TypeScript types, retry logic.
Do NOT change any business logic. Run tests after each file.
```

## Enforce Team Standards
```
Review @src/ against the standards in @GEMINI.md.
List every violation with file:line reference and the corrected code.
```

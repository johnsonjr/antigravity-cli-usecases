# 13 — Security Auditing Prompts

## OWASP Top 10 Full Audit
```
Audit @src/ for OWASP Top 10 vulnerabilities.
For each finding:
- File and line number
- Category (e.g., "A01: Broken Access Control")
- Severity: 🔴 CRITICAL / 🟠 HIGH / 🟡 MEDIUM / 🟢 LOW
- Description and the fixed code
End with a summary table.
```

## Dispatch as Background Security Agent
```
/agent "OWASP Top 10 audit of @src/. For each finding: file, line, category, severity, description, fix. Save to reports/security-audit.md"
```

## Authentication & Authorization Review
```
Audit auth in @src/:
1. JWT: secret strength, expiry, refresh token security
2. Route protection: all protected endpoints using auth middleware?
3. Authorization: IDOR risks?
4. Password handling: algorithm, brute force protection
```

## Secrets Detection (One-Shot)
```bash
agy -p "
Scan all files in this repo for accidentally committed secrets.
For each: file, line number, type of secret.
Do NOT output the actual secret values.
"
```

## Dependency Vulnerability Analysis (One-Shot)
```bash
npm audit --json | agy -p "Analyze. Prioritize: direct deps with CRITICAL/HIGH severity, ones with available fixes. Provide prioritized remediation plan."
```

## SQL Injection Audit
```
Audit all database queries in @src/ for SQL injection risks.
For each finding: show the vulnerable code and the parameterized fix.
```

## API Security Checklist
```
Review @src/routes/ against:
☐ Rate limiting
☐ Input validation and sanitization
☐ Correct HTTP status codes
☐ No sensitive data in URLs
☐ CORS not wildcard
☐ Security headers
☐ No verbose errors in production
For each failed check: file, line, fix.
```

## Threat Modeling (STRIDE)
```
STRIDE threat model for this app (read @src/ and @docs/architecture.md):
- Spoofing, Tampering, Repudiation, Information Disclosure, DoS, Elevation of Privilege
For each threat: risk rating and mitigation.
```

## JSON Output for CI/CD
```bash
agy -p "Audit @src/ for security issues. Output JSON: [{severity, file, line, category, description}]" --output-format json > security-findings.json
```

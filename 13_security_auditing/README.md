# 13 — Security Auditing

> **Skill Level:** Advanced

## ⚠️ Important
Security auditing with AI is powerful but not a substitute for professional review.

---

## Core Workflows

### 1. OWASP Top 10 Full Audit

```
Audit @src/ for OWASP Top 10 vulnerabilities.
For each finding:
- File and line number
- Category (e.g., "A01: Broken Access Control")
- Severity: 🔴 CRITICAL / 🟠 HIGH / 🟡 MEDIUM / 🟢 LOW
- Description of the risk
- The fixed code

End with a summary table.
```

### 2. Dispatch as Background Security Agent

```
/agent "Perform OWASP Top 10 audit of @src/. For each finding output: file, line, category, severity, description, fix. Save report to reports/security-audit.md"
```

Monitor:
```
/agents
```

### 3. Authentication & Authorization Review

```
Audit the auth implementation in @src/:
1. JWT: secret strength, expiry, refresh token security
2. Route protection: all protected endpoints using auth middleware?
3. Authorization: IDOR risks (can user A access user B's data?)
4. Password handling: algorithm, brute force protection
```

### 4. Secrets Detection (One-Shot)

```bash
agy -p "
Scan all files in this repo for accidentally committed secrets:
- API keys, tokens, passwords
- Private keys (RSA, SSH, PEM)
- Database connection strings with credentials
- AWS/GCP/Azure credential patterns

For each: file, line number, type of secret.
Do NOT output the actual secret values.
"
```

### 5. Dependency Vulnerability Analysis

```bash
npm audit --json | agy -p "
Analyze this audit report. Prioritize:
1. Direct dependencies (not devDependencies) with CRITICAL or HIGH severity
2. Vulnerabilities with available fixes
3. Ones requiring manual intervention
Provide a prioritized remediation plan.
"
```

### 6. API Security Checklist

```
Review @src/routes/ against this checklist:
☐ Rate limiting on all endpoints
☐ Input validation and sanitization
☐ Correct HTTP status codes
☐ No sensitive data in URL parameters
☐ CORS not wildcard
☐ Security headers (CSP, HSTS, X-Frame-Options)
☐ No verbose errors in production responses
For each failed check: file, line, fix.
```

### 7. JSON Output for CI Tooling

```bash
agy -p "Audit @src/ for security issues. Output JSON: [{severity, file, line, category, description, fix}]" --output-format json > security-findings.json
```

---

## CI/CD Integration

```yaml
# .github/workflows/security-audit.yml
name: Security Audit
on:
  schedule:
    - cron: '0 6 * * 1'  # Weekly on Mondays

jobs:
  audit:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Install Antigravity CLI
        run: curl -fsSL https://antigravity.google/cli/install.sh | bash
      - name: Run Security Audit
        env:
          ANTIGRAVITY_API_KEY: ${{ secrets.ANTIGRAVITY_API_KEY }}
        run: |
          ~/.local/bin/agy -p "OWASP Top 10 audit of @src/. Output JSON." --output-format json > security-report.json
      - name: Upload Report
        uses: actions/upload-artifact@v4
        with:
          name: security-report
          path: security-report.json
```

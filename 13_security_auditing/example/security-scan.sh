#!/bin/bash
# security-scan.sh
# Automated security audit using Antigravity CLI (agy) in one-shot mode.
# Usage: bash security-scan.sh [directory]
# Example: bash security-scan.sh ./src

TARGET_DIR="${1:-src}"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
REPORT_FILE="security-report-${TIMESTAMP}.md"

echo "=== Antigravity CLI: Security Audit ==="
echo "Scanning: ${TARGET_DIR}"
echo "Report: ${REPORT_FILE}"
echo ""

agy -p "
Perform a security audit of the code in ${TARGET_DIR}/ focusing on OWASP Top 10.

Output a Markdown report:

# Security Audit Report
Date: $(date)
Target: ${TARGET_DIR}/

## Executive Summary
[2-3 sentence overview]

## Findings

For each finding:
### [SEVERITY] Finding Name
- **File:** path/to/file.ts:LINE
- **Category:** [OWASP category]
- **Description:** What the vulnerability is
- **Risk:** What an attacker could do
- **Fix:** The corrected code

Severity: 🔴 CRITICAL | 🟠 HIGH | 🟡 MEDIUM | 🟢 LOW | ℹ️ INFO

## Summary Statistics
| Severity | Count |
|----------|-------|
| Critical | X |
| High | X |
| Medium | X |
| Low | X |

## Immediate Actions Required
[Top 3 things to fix right now]
" > "$REPORT_FILE"

echo "Report saved to: ${REPORT_FILE}"

if grep -q "🔴 CRITICAL" "$REPORT_FILE"; then
  echo "⚠️  CRITICAL security issues found! Review ${REPORT_FILE} immediately."
  exit 1
else
  echo "✅ No critical issues found. Review ${REPORT_FILE} for full details."
  exit 0
fi

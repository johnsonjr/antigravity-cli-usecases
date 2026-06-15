#!/bin/bash
# pr-review.sh
# Automated PR code review using Antigravity CLI (agy) in one-shot mode.
# Usage: bash pr-review.sh [base-branch]
# Example: bash pr-review.sh main

BASE_BRANCH="${1:-main}"
CURRENT_BRANCH=$(git branch --show-current)

echo "=== Antigravity CLI: Automated PR Review ==="
echo "Reviewing: ${CURRENT_BRANCH} → ${BASE_BRANCH}"
echo ""

DIFF=$(git diff "${BASE_BRANCH}...${CURRENT_BRANCH}")

if [ -z "$DIFF" ]; then
  echo "No changes found between ${CURRENT_BRANCH} and ${BASE_BRANCH}"
  exit 0
fi

FILES_CHANGED=$(git diff --name-only "${BASE_BRANCH}...${CURRENT_BRANCH}" | wc -l)
echo "Files changed: ${FILES_CHANGED}"
echo ""

echo "$DIFF" | agy -p "
You are a senior software engineer performing a code review.

Review this git diff and provide structured feedback in this exact format:

## Summary
[1-2 sentence overview of what changed]

## Issues Found

### 🔴 Critical (must fix before merge)
[List any critical issues, or 'None']

### 🟠 High (should fix before merge)
[List any high-priority issues, or 'None']

### 🟡 Medium (consider fixing)
[List any medium-priority issues, or 'None']

### 🟢 Low (nice to have)
[List any low-priority issues, or 'None']

## Positive Observations
[What was done well]

## Recommendation
[ ] ✅ APPROVE
[ ] ⚠️ APPROVE WITH COMMENTS  
[ ] ❌ REQUEST CHANGES

Mark one with [x].
"

echo ""
echo "=== Review complete ==="

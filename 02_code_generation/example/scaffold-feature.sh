#!/bin/bash
# scaffold-feature.sh
# Scaffold a new feature using Antigravity CLI (agy) with plan-before-execute pattern.
# Usage: bash scaffold-feature.sh <feature-name> [description]
# Example: bash scaffold-feature.sh user-preferences "CRUD endpoints for user preferences"

FEATURE_NAME="${1}"
DESCRIPTION="${2:-A new feature}"

if [ -z "$FEATURE_NAME" ]; then
  echo "Usage: $0 <feature-name> [description]"
  echo "Example: $0 user-preferences 'CRUD endpoints for user preferences'"
  exit 1
fi

echo "=== Antigravity CLI: Feature Scaffolding ==="
echo "Feature: $FEATURE_NAME"
echo "Description: $DESCRIPTION"
echo ""

# Step 1: Plan before creating files
echo "Step 1: Planning the feature..."
PLAN=$(agy -p "
Plan (do NOT write code yet) how to scaffold a feature called '$FEATURE_NAME' for this project.
Description: $DESCRIPTION

Analyze the existing patterns in @src/ and propose:
1. Files to create (with paths following existing conventions)
2. Files to modify (with what changes)
3. Any database migrations needed
4. Test files to create

Output ONLY the plan as a numbered list.
")

echo "$PLAN"
echo ""

# Step 2: Ask for confirmation
read -p "Proceed with scaffolding? (y/N): " CONFIRM
if [[ ! "$CONFIRM" =~ ^[Yy]$ ]]; then
  echo "Scaffolding cancelled."
  exit 0
fi

# Step 3: Execute
echo ""
echo "Step 2: Scaffolding files..."
agy -p "
Implement the feature '$FEATURE_NAME' for this project.
Description: $DESCRIPTION

Follow ALL existing patterns in this codebase (read @src/ first).
After creating each file, confirm what was created.
When all files are created:
1. Run: npm run build
2. Fix any compilation errors
3. Run: npm test
4. Fix any test failures
5. Print a summary of all files created/modified
"

echo ""
echo "=== Scaffolding complete ==="

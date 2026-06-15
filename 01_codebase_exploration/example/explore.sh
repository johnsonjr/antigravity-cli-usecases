#!/bin/bash
# explore.sh
# Codebase exploration using Antigravity CLI (agy) in one-shot mode.
# Usage: bash explore.sh [/path/to/project]

PROJECT_DIR="${1:-.}"
cd "$PROJECT_DIR"

echo "=== Antigravity CLI: Codebase Exploration ==="
echo ""

echo "1. High-level architecture overview..."
agy -p "
Analyze this repository and provide:
1. A one-paragraph description of what this project does
2. The main entry point file(s)
3. A table of top-level directories and their responsibilities
4. The tech stack (languages, frameworks, key dependencies)
"

echo ""
echo "2. Dependency summary..."
if [ -f "package.json" ]; then
  cat package.json | agy -p "List all production dependencies with a one-line description of each"
elif [ -f "requirements.txt" ]; then
  cat requirements.txt | agy -p "List all Python dependencies with a one-line description of each"
elif [ -f "go.mod" ]; then
  cat go.mod | agy -p "List all Go module dependencies with a one-line description of each"
fi

echo ""
echo "3. Context check..."
agy inspect

echo ""
echo "=== Exploration complete ==="

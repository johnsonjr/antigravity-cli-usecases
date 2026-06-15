#!/bin/bash
# generate-tests.sh
# Automatically generate Jest unit tests using Antigravity CLI (agy).
# Usage: bash generate-tests.sh [source-file]
# Example: bash generate-tests.sh src/services/billing.ts

SOURCE_FILE="${1}"

if [ -z "$SOURCE_FILE" ]; then
  echo "Usage: $0 <source-file>"
  echo "Example: $0 src/services/billing.ts"
  exit 1
fi

if [ ! -f "$SOURCE_FILE" ]; then
  echo "Error: File not found: $SOURCE_FILE"
  exit 1
fi

# Derive the test file path
TEST_FILE=$(echo "$SOURCE_FILE" | sed 's|src/|src/__tests__/|' | sed 's|\.ts$|.test.ts|')
TEST_DIR=$(dirname "$TEST_FILE")

echo "=== Antigravity CLI: Test Generation ==="
echo "Source: $SOURCE_FILE"
echo "Test output: $TEST_FILE"
echo ""

mkdir -p "$TEST_DIR"

agy -p "
Read @${SOURCE_FILE} and generate a comprehensive Jest test suite.

Requirements:
- Test EVERY exported function and class
- Cover: happy path, all error paths, edge cases (null, empty, boundary values)
- Mock all external dependencies using jest.mock()
- Use descriptive test names: 'should [do X] when [condition Y]'
- Add beforeEach/afterEach to clean up mocks
- Aim for 100% branch coverage
- Follow the TypeScript type system (no casting to any)

Output ONLY the test code — no explanations, no markdown fences.
" > "$TEST_FILE"

if [ $? -eq 0 ] && [ -s "$TEST_FILE" ]; then
  echo "✅ Tests generated: $TEST_FILE"
  echo ""
  echo "Running tests..."
  npx jest "$TEST_FILE" --no-coverage 2>&1 | tail -20
else
  echo "❌ Test generation failed"
  exit 1
fi

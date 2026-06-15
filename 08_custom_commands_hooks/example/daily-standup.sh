#!/bin/bash
# daily-standup.sh
# Generate a daily standup report using Antigravity CLI (agy).
# Usage: bash daily-standup.sh [your-name]
# Or just use the /standup skill: copy example/commands/standup.toml to ~/.agents/skills/standup.md

AUTHOR="${1:-$(git config user.name)}"
TODAY=$(date +%Y-%m-%d)
YESTERDAY=$(date -d "yesterday" +%Y-%m-%d 2>/dev/null || date -v-1d +%Y-%m-%d)

echo "=== Antigravity CLI: Daily Standup Generator ==="
echo "Author: ${AUTHOR}"
echo "Date: ${TODAY}"
echo ""

RECENT_COMMITS=$(git log \
  --since="${YESTERDAY} 00:00:00" \
  --until="${TODAY} 23:59:59" \
  --author="${AUTHOR}" \
  --oneline 2>/dev/null)

if [ -z "$RECENT_COMMITS" ]; then
  RECENT_COMMITS="No commits in this period"
fi

echo "Recent commits:"
echo "$RECENT_COMMITS"
echo ""

STANDUP=$(echo "
Recent commits by ${AUTHOR}:
${RECENT_COMMITS}

Current git status:
$(git status --short 2>/dev/null | head -20)
" | agy -p "
Based on these git commits and status, generate a concise daily standup:

**✅ Yesterday**
[Completed work from commits — be specific]

**📋 Today**
[2-3 logical next steps based on commit patterns and current status]

**🚧 Blockers**
[Any TODO/FIXME comments added, or 'None']

3 bullet points max per section.
")

echo "$STANDUP"

# Copy to clipboard (macOS)
if command -v pbcopy &> /dev/null; then
  echo "$STANDUP" | pbcopy
  echo ""
  echo "✅ Copied to clipboard!"
fi

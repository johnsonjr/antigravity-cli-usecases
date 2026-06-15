#!/bin/bash
# analyze-data.sh
# Analyze a CSV or JSON file using Antigravity CLI (agy) in one-shot mode.
# Usage: bash analyze-data.sh <file> [question]
# Example: bash analyze-data.sh sales.csv "What are the top 5 products by revenue?"

FILE="${1}"
QUESTION="${2:-Give me a comprehensive summary and key insights from this data.}"

if [ -z "$FILE" ]; then
  echo "Usage: $0 <file.csv|file.json> [optional question]"
  exit 1
fi

if [ ! -f "$FILE" ]; then
  echo "Error: File not found: $FILE"
  exit 1
fi

EXTENSION="${FILE##*.}"
FILENAME=$(basename "$FILE")
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
REPORT="analysis_${TIMESTAMP}.md"

echo "=== Antigravity CLI: Data Analysis ==="
echo "File: $FILE ($EXTENSION)"
echo "Question: $QUESTION"
echo "Report: $REPORT"
echo ""

if [ "$EXTENSION" = "csv" ]; then
  PROMPT="
You are a data analyst. Analyze this CSV data from '$FILENAME'.

Question: $QUESTION

Also provide:
1. Data Overview (rows, columns, data types detected)
2. Key Statistics (min, max, mean for numeric columns)
3. Data Quality (missing values, outliers, anomalies)
4. Key Insights (top 3-5 findings)
5. Recommendations

Format as a Markdown report with tables where helpful.
"
elif [ "$EXTENSION" = "json" ]; then
  PROMPT="
You are a data analyst. Analyze this JSON data from '$FILENAME'.

Question: $QUESTION

Also provide:
1. Data Structure (shape and nesting)
2. Key Statistics (counts, distributions)
3. Data Quality (missing/null fields, inconsistencies)
4. Key Insights (top 3-5 findings)
5. Recommendations

Format as a Markdown report with tables where helpful.
"
else
  PROMPT="Analyze this data file '$FILENAME' and answer: $QUESTION"
fi

cat "$FILE" | agy -p "$PROMPT" > "$REPORT"

if [ $? -eq 0 ]; then
  echo "✅ Analysis complete: $REPORT"
  echo ""
  head -50 "$REPORT"
else
  echo "❌ Analysis failed"
  exit 1
fi

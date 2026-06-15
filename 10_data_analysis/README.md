# 10 — Data Analysis

> **Skill Level:** Intermediate  
> **Best for:** CSV/JSON analysis, SQL query generation, data pipelines, report generation

## When to Use This
- Analyze datasets without opening a notebook
- Write or debug complex SQL queries
- Transform data formats (CSV → JSON, JSON → SQL, etc.)
- Generate summary reports from raw data

---

## Core Workflows

### 1. CSV Analysis (Stdin)

```bash
cat sales_2025.csv | agy -p "Analyze this sales data:
1. Total revenue by month
2. Top 10 products by units sold
3. Month with highest growth rate
4. Any anomalies or outliers"
```

---

### 2. JSON Transformation

```
Read @data/users.json and:
1. Flatten nested objects to CSV: id, name, email, signup_date, plan_name
2. Group users by plan type
3. Output to data/users_processed.csv
```

---

### 3. Natural Language SQL Query

```
Using the schema in @schema.sql, write a PostgreSQL query that shows:
- Monthly Recurring Revenue (MRR) for the last 12 months
- Broken down by plan type (basic/pro/enterprise)
- Month-over-month growth percentage
- Only counting active subscriptions (status = 'active')
```

---

### 4. Log File Analysis (One-Shot)

```bash
tail -n 5000 /var/log/app.log | agy -p "
Analyze this log:
1. Top 10 most frequent error messages
2. Error rate per hour over the last 24 hours
3. Any error spikes or unusual patterns
4. Services with the most errors
"
```

---

### 5. Dispatch as Background Subagent

For large datasets or complex analysis, dispatch to a subagent:

```
/agent "Read all CSV files in @data/raw/, validate against @data/schema.json, transform and clean the data, deduplicate by email, output to @data/processed/, log errors to @data/errors.log. Report summary when done."
```

---

### 6. Executive Summary Report (One-Shot)

```bash
agy -p "Read @data/q4_metrics.json and generate an executive summary in plain English with key metrics table, 3 wins, 3 concerns, and 3 actionable recommendations." > reports/q4_summary.md
```

---

### 7. Structured JSON Output for Pipelines

```bash
# Get analysis results as JSON for further processing
cat data.csv | agy -p "Analyze this data and extract the top insights." --output-format json
```

---

## Tips
- Pipe data via stdin: `cat file | agy -p "..."`
- Use `--output-format json` for machine-readable analysis output
- For large datasets, use `/agent` to run analysis as a background subagent
- Use MCP PostgreSQL server for live database queries (see `07_mcp_integrations`)

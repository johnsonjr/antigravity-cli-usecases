# 10 — Data Analysis Prompts

## CSV Analysis (One-Shot)
```bash
cat sales_2025.csv | agy -p "Analyze this sales data:
1. Total revenue by month
2. Top 10 products by units sold
3. Month with highest growth rate
4. Any anomalies or outliers"
```

## JSON Transformation
```
Read @data/users.json and:
1. Flatten to CSV: id, name, email, signup_date, plan_name
2. Group users by plan type
3. Output to data/users_processed.csv
```

## Natural Language SQL
```
Using @schema.sql, write a PostgreSQL query showing:
- Monthly MRR for the last 12 months
- Breakdown by plan type (basic/pro/enterprise)
- Month-over-month growth percentage
- Only active subscriptions
```

## Log File Analysis (One-Shot)
```bash
tail -n 5000 /var/log/app.log | agy -p "
Analyze this log:
1. Top 10 most frequent error messages
2. Error rate per hour over 24h
3. Any error spikes or unusual patterns
4. Services with the most errors"
```

## Background Data Pipeline (Subagent)
```
/agent "Read all CSV files in @data/raw/, validate against @data/schema.json, transform (normalize phones, lowercase emails), deduplicate by email, output to @data/processed/, log errors to @data/errors.log. Print summary when done."
```

## Executive Summary (One-Shot)
```bash
agy -p "Read @data/q4_metrics.json and generate an executive summary in plain English. Include: key metrics table, 3 wins, 3 concerns, 3 actionable recommendations." > reports/q4_summary.md
```

## JSON Output for Pipelines
```bash
cat data.csv | agy -p "Analyze this data and extract the top insights as a JSON array of findings." --output-format json
```

## Database Schema Design
```
Design a PostgreSQL schema for a multi-tenant SaaS app:
- Organizations, Users (with roles), Projects, Tasks
Include: tables, columns, foreign keys, indexes, RLS policies.
Output as numbered migration SQL files.
```

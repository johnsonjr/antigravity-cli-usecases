# 07 — MCP Integrations Prompts

## Verify MCP Setup
```bash
# Check which MCP servers agy has loaded
agy inspect
```

## GitHub MCP — Prompts
```
List all open GitHub issues for this repo, group by label, and suggest a priority order.
```
```
Read issue #142 from GitHub and implement the fix in this codebase.
```
```
Search GitHub issues for "authentication timeout" and summarize the common root causes.
```
```
Review my staged changes (git diff --staged), write a PR description, and create a pull request to main.
```

## Database MCP — Prompts
```
How many users signed up in the last 30 days, broken down by week?
```
```
Describe every table in this database and its relationships. Generate an ER diagram in Mermaid.
```
```
Check the users table for data quality issues: null emails, duplicates, malformed phone numbers.
```
```
I need to add soft-delete to the products table. Generate and explain the migration SQL.
```

## Web Search MCP — Prompts
```
Search for the current best practices for JWT refresh token rotation in 2025, then implement them in @src/auth.ts.
```
```
What are the breaking changes in React 19? Update @src/ to be compatible.
```
```
Fetch the Stripe webhooks documentation and generate a verified webhook handler for this Express app.
```

## Dispatch MCP Tasks as Subagents
```
/agent "Query the database to find all users who haven't logged in for 90 days. Generate a CSV report and save to reports/inactive-users.csv"
```

## MCP Config Location (Antigravity CLI)
> Unlike Gemini CLI's `settings.json`, MCP servers in Antigravity CLI are configured in:
> `~/.gemini/config/mcp_config`

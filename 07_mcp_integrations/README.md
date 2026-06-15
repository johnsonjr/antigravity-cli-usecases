# 07 — MCP (Model Context Protocol) Integrations

> **Skill Level:** Advanced  
> **Best for:** Connecting agy to external services: GitHub, databases, web, Slack, Jira, and more

## What is MCP?
MCP (Model Context Protocol) acts as a **universal plugin system** for AI agents. It lets Antigravity CLI connect to external services and data sources as if they were native tools.

---

## Setup

In Antigravity CLI, MCP servers are configured in **standalone config files** (not bundled inside `settings.json` like in Gemini CLI). They live in `~/.gemini/config/mcp_config`.

Create or edit `~/.gemini/config/mcp_config`:
```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "your-token-here"
      }
    },
    "postgres": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-postgres", "postgresql://localhost/mydb"]
    },
    "brave-search": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-brave-search"],
      "env": {
        "BRAVE_API_KEY": "your-key-here"
      }
    }
  }
}
```

> **Tip:** Run `agy inspect` to verify your MCP servers are being detected correctly.

---

## GitHub MCP

### Use Cases
```bash
# List open issues and prioritize
agy -p "List all open GitHub issues for this repo, group by label, and suggest priority order"

# Create a PR from current changes
agy -p "Review my staged changes, write a PR description, and create a pull request to main"

# Implement a GitHub issue
agy -p "Read issue #142 from GitHub and implement the fix"
```

---

## Database MCP (PostgreSQL / SQLite)

### Use Cases
```bash
# Natural language SQL queries
agy -p "How many users signed up last week broken down by day?"

# Schema exploration
agy -p "Describe all tables in this database and their relationships. Generate an ER diagram in Mermaid."

# Data quality check
agy -p "Check the users table for data quality issues: missing emails, duplicate records, invalid formats"

# Generate migrations
agy -p "I need to add soft-delete to the products table. Generate the migration SQL."
```

---

## Web Search MCP (Brave Search)

### Use Cases
```bash
# Research before implementing
agy -p "Search for best practices for implementing JWT refresh tokens in 2025, then implement it in @src/auth.ts"

# Stay current with library updates
agy -p "What breaking changes are in React 19? Update @src/ to be compatible."
```

---

## Verify MCP Config

```bash
# Check all loaded MCP servers, plugins, and context files
agy inspect
```

Or in the TUI session:
```
/inspect
```

---

## Available Community MCP Servers

| Server | Package | Purpose |
|--------|---------|---------|
| GitHub | `@modelcontextprotocol/server-github` | Issues, PRs, repos |
| PostgreSQL | `@modelcontextprotocol/server-postgres` | Database queries |
| SQLite | `@modelcontextprotocol/server-sqlite` | Local database |
| Filesystem | `@modelcontextprotocol/server-filesystem` | File access |
| Brave Search | `@modelcontextprotocol/server-brave-search` | Web search |
| Slack | `@modelcontextprotocol/server-slack` | Messages, channels |
| Puppeteer | `@modelcontextprotocol/server-puppeteer` | Browser automation |

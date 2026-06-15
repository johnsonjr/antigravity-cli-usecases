# Antigravity CLI (`agy`) — Quick Reference Cheat Sheet

## Core Commands

```bash
# Start interactive TUI session
agy

# One-shot (non-interactive)
agy -p "your prompt here"

# One-shot with JSON output (for scripting/pipelines)
agy -p "your prompt" --output-format json

# Pipe stdin
cat file.txt | agy -p "summarize this"
echo "context" | agy -p "answer based on this"

# Inspect loaded context (GEMINI.md, plugins, hooks, MCP servers)
agy inspect
```

---

## Installation

```bash
# macOS / Linux
curl -fsSL https://antigravity.google/cli/install.sh | bash

# Windows (PowerShell)
irm https://antigravity.google/cli/install.ps1 | iex

# Migrate from Gemini CLI
agy plugin import gemini

# Verify
agy --version
```

---

## Slash Commands (In TUI Session)

| Command | Description |
|---------|-------------|
| `/help` | List all commands |
| `/agent <task>` | Dispatch task to background subagent |
| `/agents` | Monitor all active background agents |
| `/inspect` | View GEMINI.md, plugins, hooks, MCP servers |
| `/config` | Open configuration |
| `/keybindings` | View/customize keyboard shortcuts |
| `/init` | Generate GEMINI.md for current project |
| `/clear` | Clear conversation context |

**Keyboard Shortcuts:**
- `Ctrl+K` — Approve tool usage instantly

---

## Context Injection

```
# Inject a specific file
Explain @src/auth.ts

# Inject multiple files
Compare @src/auth.ts and @src/auth-v2.ts

# Inject a directory
Review all files in @src/routes/
```

---

## Plugin Management

```bash
# List installed plugins
agy plugin list

# Install a plugin
agy plugin install <url-or-path>

# Remove a plugin
agy plugin uninstall <name>

# Migrate from Gemini CLI extensions
agy plugin import gemini
```

---

## Skills (Custom Slash Commands)

Skills are **Markdown files** that become slash commands automatically.

```bash
# Global skills (all projects)
~/.agents/skills/<skill-name>.md

# Project skills
<project>/.agents/skills/<skill-name>.md

# Verify skills are loaded
agy inspect
```

---

## MCP Configuration

MCP servers are configured in `~/.gemini/config/mcp_config` (standalone file, not settings.json):

```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": { "GITHUB_PERSONAL_ACCESS_TOKEN": "..." }
    }
  }
}
```

---

## Environment Variables

| Variable | Purpose |
|----------|---------|
| `ANTIGRAVITY_API_KEY` | API key for non-interactive / CI auth |
| `ANTIGRAVITY_MODEL` | Default model to use |

---

## Hooks

Hooks are configured in `hooks.json` in your plugin or project config:

```json
{
  "hooks": {
    "BeforeTool": [
      {
        "name": "safety-check",
        "command": "bash .agents/hooks/safety.sh"
      }
    ]
  }
}
```

> **Migration note:** Hook args changed from Gemini CLI.  
> Use `.toolCall.args.CommandLine` (not `.tool_input.command`).

---

## Common Workflows

```bash
# Code review on staged changes
git diff --staged | agy -p "Review this diff for bugs and security issues"

# Generate tests for a file
agy -p "Generate Jest tests for @src/services/user.ts"

# Analyze logs
tail -n 1000 /var/log/app.log | agy -p "Summarize errors and identify the most frequent issues"

# Generate a changelog
git log --oneline v1.0.0..HEAD | agy -p "Generate CHANGELOG.md entry using Keep a Changelog format"

# Security audit
agy -p "OWASP Top 10 audit of @src/. Output JSON." --output-format json > findings.json

# Dispatch long task to background
# (in TUI): /agent "Refactor @src/services/ to use dependency injection"

# Monitor agents
# (in TUI): /agents
```

---

## Key Differences from Gemini CLI

| Gemini CLI | Antigravity CLI |
|-----------|-----------------|
| `gemini` | `agy` |
| `gemini --headless "..."` | `agy -p "..."` |
| `gemini auth login` | Antigravity 2.0 app |
| `gemini extensions install` | `agy plugin install` |
| `~/.gemini/commands/*.toml` | `.agents/skills/*.md` |
| `settings.json` (MCP) | `~/.gemini/config/mcp_config` |
| Background: manual `&` | Native `/agent` + `/agents` |
| `GEMINI_API_KEY` | `ANTIGRAVITY_API_KEY` |
| Node.js | Go (faster) |

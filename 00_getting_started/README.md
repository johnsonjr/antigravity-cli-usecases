# 00 — Getting Started with Antigravity CLI

> **Skill Level:** Beginner  
> **Time to complete:** ~20 minutes

## What You'll Learn
- How to install Antigravity CLI (`agy`)
- How to authenticate via the Antigravity 2.0 app
- How to run your first interactive and one-shot prompts
- How to configure a project with `GEMINI.md`
- Essential slash commands and keyboard shortcuts

---

## 1. Installation

```bash
# macOS / Linux — native binary installer
curl -fsSL https://antigravity.google/cli/install.sh | bash

# Windows (PowerShell)
irm https://antigravity.google/cli/install.ps1 | iex

# Windows (CMD)
curl -fsSL https://antigravity.google/cli/install.cmd -o install.cmd && install.cmd && del install.cmd

# Verify installation
agy --version
```

> **Note:** It's recommended to install the [Antigravity 2.0 app](https://antigravity.google) as well — the CLI and app share the same authentication session.

---

## 2. Authentication

Authentication is handled through the **Antigravity 2.0 application**. Sign in there and your `agy` session is automatically authenticated.

For CI/CD and headless environments:
```bash
export ANTIGRAVITY_API_KEY="your-api-key-here"
```

---

## 3. Migrate from Gemini CLI

If you were using Gemini CLI, import your existing config in one command:
```bash
agy plugin import gemini
```
This migrates: extensions → plugins, auth state, and preferences.

---

## 4. First Interactive Session

```bash
# Start an interactive TUI session in any directory
cd /your/project
agy
```

**Starter prompts to try:**
- `"What files are in this directory and what does each one do?"`
- `"Summarize the purpose of this project in 3 bullet points"`
- `"What programming languages are used here?"`

---

## 5. One-Shot (Non-Interactive) Mode

```bash
# Single prompt, returns result and exits
agy -p "Explain the structure of this project"

# With structured JSON output (for scripting)
agy -p "List all API endpoints in src/routes/" --output-format json

# Pipe stdin into agy
cat error.log | agy -p "Summarize the top errors in this log"
```

---

## 6. Essential Slash Commands (In TUI Session)

| Command | Description |
|---------|-------------|
| `/help` | Show all available commands |
| `/agents` | Monitor status of active background agents |
| `/inspect` | View loaded GEMINI.md, plugins, hooks, and MCP config |
| `/config` | Open configuration settings |
| `/keybindings` | View and customize keyboard shortcuts |
| `/agent <task>` | Dispatch a task to a background subagent |
| `/clear` | Clear the conversation context |

**Keyboard Shortcuts:**
- `Ctrl+K` — Approve tool usage instantly

---

## 7. Context Injection with `@`

Explicitly add files to the context window:
```
Explain the login logic in @src/auth.ts and how it calls @src/db.ts
```

---

## 8. Inspect Your Project Context

```bash
# Verify what agy sees: GEMINI.md files, plugins, hooks, MCP servers
agy inspect
```
Use this to debug why the agent might not be following expected rules.

---

## 9. Key Configuration Files

| File | Location | Purpose |
|------|----------|---------|
| `GEMINI.md` | `~/.gemini/GEMINI.md` | Global instructions (all projects) |
| `GEMINI.md` | `<project>/GEMINI.md` | Project-specific instructions |
| Skills | `.agents/skills/*.md` | Custom slash commands |
| Hooks | `hooks.json` | Lifecycle event automation |
| MCP Config | `~/.gemini/config/mcp_config` | MCP server definitions |

---

## Next Steps
- → [01_codebase_exploration](../01_codebase_exploration/) — Navigate unfamiliar codebases
- → [08_skills_hooks](../08_skills_hooks/) — Create your own custom Skills (slash commands)
- → [09_multiagent_workflows](../09_multiagent_workflows/) — Run tasks with async subagents
- → [14_gemini_md_templates](../14_gemini_md_templates/) — Ready-made GEMINI.md templates

# 08 — Skills & Hooks

> **Skill Level:** Advanced  
> **Best for:** Team standardization, reusable slash commands, lifecycle automation, middleware

## What Changed from Gemini CLI?

| Gemini CLI | Antigravity CLI |
|-----------|-----------------|
| Custom commands via `~/.gemini/commands/*.toml` | **Skills** via `.agents/skills/*.md` (Markdown files) |
| `BeforeTool` / `AfterTool` in `settings.json` | Hooks via `hooks.json` in plugin or project config |
| `gemini extensions` | `agy plugin` |

---

## Skills — Custom Slash Commands

**Skills** are **Markdown files** in `.agents/skills/` that automatically become slash commands.  
No TOML syntax needed — just plain Markdown with a title and prompt.

### Setup Location
```
~/.agents/skills/         ← Global (all projects)
<project>/.agents/skills/ ← Local (project-specific)
```

### Skill File Structure

Each `.md` file = one slash command.  
The filename becomes the command name.

---

#### Example: `review.md` → `/review`

```markdown
# Review

Perform a thorough code review of staged changes.

Run: git diff --staged

Review the output for:

1. **Correctness** — Logic errors, off-by-one errors, null pointer risks, race conditions
2. **Security** — Injection risks, missing auth checks, exposed sensitive data  
3. **Performance** — N+1 queries, unnecessary loops, missing indexes
4. **Code Quality** — Naming clarity, DRY violations, functions > 30 lines
5. **Tests** — Are new functions covered by tests?

Format as structured Markdown with severity ratings:
🔴 CRITICAL | 🟠 HIGH | 🟡 MEDIUM | 🟢 LOW

End with: **APPROVE ✅ / APPROVE WITH COMMENTS ⚠️ / REQUEST CHANGES ❌**
```

---

#### Example: `standup.md` → `/standup`

```markdown
# Standup

Generate a daily standup report from recent git activity.

Run these commands:
1. git log --since="yesterday" --author="$(git config user.name)" --oneline
2. git status --short

Based on the output, generate a standup in this format:

**✅ Yesterday**
[Bullet points of completed work. Be specific.]

**📋 Today**  
[2-3 logical next steps based on commit history and current status]

**🚧 Blockers**
[Any TODO/FIXME comments added yesterday, or "None"]

Keep each section to 3 bullet points max.
```

---

#### Example: `changelog.md` → `/changelog`

```markdown
# Changelog

Generate a CHANGELOG.md entry from git history since the last tag.

Run:
1. git tag --sort=-version:refname | head -1  (gets last release tag)
2. git log <last-tag>..HEAD --oneline --no-merges

Generate CHANGELOG.md content using Keep a Changelog format:

## [Unreleased]

### Added
### Changed  
### Deprecated
### Removed
### Fixed
### Security

Skip categories with no relevant commits.
Write user-facing descriptions, not commit message jargon.
```

---

## Plugins

Plugins replace Gemini CLI extensions. They bundle skills, MCP servers, hooks, and other capabilities.

```bash
# Install a plugin
agy plugin install <url-or-path>

# List installed plugins
agy plugin list

# Remove a plugin
agy plugin uninstall <name>

# Migrate from Gemini CLI extensions
agy plugin import gemini
```

---

## Hooks

Hooks run scripts at lifecycle events. They are configured in `hooks.json`.

### Hook Types
| Hook | Fires When | Use Case |
|------|-----------|---------|
| `BeforeTool` | Before any tool executes | Block dangerous actions |
| `AfterTool` | After a tool returns | Log or transform outputs |
| `BeforePrompt` | Before prompt is sent | Inject dynamic context |
| `AfterAgent` | When agent session ends | Notifications, cleanup |

> **Migration note:** Hook input fields changed from Gemini CLI.  
> Use `.toolCall.args.CommandLine` (not `.tool_input.command`) in Antigravity CLI hooks.

### Example `hooks.json` — Block Dangerous Deletions

```json
{
  "hooks": {
    "BeforeTool": [
      {
        "name": "block-dangerous-files",
        "description": "Prevent deleting .env or production files",
        "command": "bash",
        "args": ["-c", "if echo \"$TOOL_CALL_ARGS\" | grep -qE '\\.env|\\.prod\\.'; then echo 'Blocked: Cannot modify this file'; exit 1; fi"]
      }
    ]
  }
}
```

---

## Tips
- Share `.agents/skills/` in your repo for team-wide custom commands
- Run `agy inspect` to verify skills and hooks are loaded correctly
- Skills are plain Markdown — easy to read, version-control, and share

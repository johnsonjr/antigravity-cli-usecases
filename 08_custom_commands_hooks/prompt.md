# 08 — Skills & Hooks Prompts

## Install Your Custom Skills
```bash
# Copy Skills to global directory (available in all projects)
cp example/commands/review.toml ~/.agents/skills/review.md
cp example/commands/standup.toml ~/.agents/skills/standup.md
cp example/commands/changelog.toml ~/.agents/skills/changelog.md

# Or copy to project-specific directory
mkdir -p .agents/skills/
cp example/commands/review.toml .agents/skills/review.md
```

## Use Skills in a Session
```
/review
```
```
/standup
```
```
/changelog
```

## Verify Skills are Loaded
```bash
agy inspect
```

## Create a New Skill
```
I want a /debug skill that:
1. Runs npm test and captures failing output
2. Identifies the root cause from the failure
3. Proposes and applies a fix
4. Re-runs tests to confirm

Generate a Markdown skill file (.agents/skills/debug.md) for this.
```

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

## Hooks — Block Dangerous Operations
```
Generate a BeforeTool hooks.json entry that blocks agy from:
- Deleting any file matching *.env or *.prod.*
- Running `rm -rf` commands
- Writing to /dist or /build directories

Include the hooks.json snippet and the bash script.
Note: use .toolCall.args.CommandLine (not .tool_input.command) for Antigravity CLI hooks.
```

## Hooks — Inject Dynamic Context
```
Generate a BeforePrompt hook that:
1. Reads the current git branch name
2. Extracts a Jira ticket ID (format: ABC-1234)
3. Fetches the ticket title from the Jira API
4. Prepends that context to every prompt

Generate both the hook script and hooks.json config.
```

## One-Shot Standup (No Skill Required)
```bash
bash example/daily-standup.sh "Your Name"
```

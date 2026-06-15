# Getting Started — Example Prompts

## Orientation Prompts (Interactive TUI)
```
What files are in this directory and what is each one responsible for?
```
```
Summarize the purpose of this project in 3 bullet points.
```
```
What programming languages and frameworks are used in this project?
```

## One-Shot (Non-Interactive) Prompts
```bash
# Explain structure from the command line
agy -p "What does this project do? Read @README.md and summarize."

# List all dependencies with descriptions
agy -p "Read @package.json and describe each production dependency in one line."

# Get JSON output for scripting
agy -p "List all exported functions in @src/utils/ as JSON" --output-format json
```

## Context-Aware Prompts (use @ to inject files)
```
Read @README.md and tell me what this project does and who it's for.
```
```
Look at @package.json and list all dependencies with a one-line description of each.
```

## Setup Prompts
```
/init
```
> Generates a starter GEMINI.md tailored to your project

```
What should I add to my GEMINI.md to make you more helpful for this project?
```

## Inspect & Debug Your Setup
```bash
# Verify what agy sees: context files, plugins, hooks, MCP config
agy inspect
```
```
/inspect
```
> Use this if agy isn't following your GEMINI.md rules — check what's actually loaded.

## Migrate from Gemini CLI
```bash
# One-time migration of your existing Gemini CLI setup
agy plugin import gemini
```

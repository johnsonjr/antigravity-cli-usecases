# Antigravity CLI Use Cases Repository

## Overview
This is a structured reference repository documenting real-world use cases for the **Antigravity CLI** (`agy`) — Google's high-performance, async-first successor to Gemini CLI.
It is organized into 15 numbered sections, each covering a different use-case category.

## The CLI Command
- **Primary command:** `agy`
- **Non-interactive / scripting:** `agy -p "your prompt"`
- **Inspect context:** `agy inspect`
- **Plugin management:** `agy plugin list / install / uninstall`

## Repository Structure
- `00_getting_started/` — Installation, auth, GEMINI.md basics
- `01_codebase_exploration/` — Navigating and understanding codebases
- `02_code_generation/` — Scaffolding and generating code
- `03_code_review_refactoring/` — Automated reviews and refactors
- `04_debugging_testing/` — Bug hunting and test generation
- `05_documentation/` — Docs, READMEs, JSDoc, ADRs
- `06_devops_cicd/` — CI/CD integration and automation
- `07_mcp_integrations/` — Model Context Protocol examples
- `08_skills_hooks/` — Skills (markdown slash commands) and lifecycle hooks
- `09_multiagent_workflows/` — Orchestrating multiple async agents
- `10_data_analysis/` — Data exploration and transformation
- `11_system_administration/` — Infra and system admin
- `12_content_research/` — Research, summarization, writing
- `13_security_auditing/` — Security reviews
- `14_gemini_md_templates/` — GEMINI.md templates for projects
- `docs/` — Guides, cheat sheets, learning roadmap

## How to Use This Repository
When a user asks about a specific Antigravity CLI use case, point them to the relevant section.
Each section has a README.md with detailed workflows and a prompt.md with ready-to-run prompts.

## Key Principles
- Always include real, copy-pasteable prompts using `agy` syntax
- Reference specific files with @ when demonstrating context injection
- Include both basic and advanced variations of each workflow
- Show `agy -p "..."` examples for headless/automation use cases
- Highlight async subagent patterns — Antigravity CLI's key differentiator

# 🚀 Antigravity CLI — Use Cases Repository

> A structured, hands-on collection of **real-world use cases** for Google's Antigravity CLI (`agy`)  
> — the high-performance, async-first successor to Gemini CLI.

---

## 📁 Repository Structure

```
antigravity-cli-usecase/
├── 00_getting_started/          # Installation, auth, first prompts
├── 01_codebase_exploration/     # Understand and navigate large codebases
├── 02_code_generation/          # Scaffold, generate, and complete code
├── 03_code_review_refactoring/  # Automated code reviews and refactoring
├── 04_debugging_testing/        # Bug hunting and test generation
├── 05_documentation/            # Auto-generate docs, comments, READMEs
├── 06_devops_cicd/              # CI/CD integration and automation
├── 07_mcp_integrations/         # Model Context Protocol server examples
├── 08_skills_hooks/             # Skills (slash commands) and lifecycle hooks
├── 09_multiagent_workflows/     # Async subagent orchestration
├── 10_data_analysis/            # Data exploration and transformation
├── 11_system_administration/    # Cloud, infra, and system admin tasks
├── 12_content_research/         # Research, summarization, writing
├── 13_security_auditing/        # Security reviews and vulnerability scanning
├── 14_gemini_md_templates/      # GEMINI.md templates for common project types
└── docs/                        # Deep-dive guides and reference material
```

---

## 🚀 Quick Start

### 1. Install Antigravity CLI

```bash
# macOS / Linux
curl -fsSL https://antigravity.google/cli/install.sh | bash

# Windows (PowerShell)
irm https://antigravity.google/cli/install.ps1 | iex
```

### 2. Authenticate
Install the [Antigravity 2.0 app](https://antigravity.google) and sign in — the CLI shares the same auth session.

### 3. Run your first prompt

```bash
# Interactive session
agy

# One-shot (non-interactive)
agy -p "Explain the structure of this project"
```

### 4. Migrate from Gemini CLI

```bash
# Import your existing Gemini CLI config, plugins, and auth
agy plugin import gemini
```

---

## 🗺️ Use Case Categories

| # | Category | Skill Level | Key Topics |
|---|----------|-------------|------------|
| 00 | Getting Started | Beginner | Install, auth, GEMINI.md, slash commands |
| 01 | Codebase Exploration | Beginner | Repo mapping, architecture diagrams, `@` context |
| 02 | Code Generation | Beginner–Intermediate | Scaffolding, boilerplate, completions |
| 03 | Code Review & Refactoring | Intermediate | PR reviews, smell detection, large-scale refactors |
| 04 | Debugging & Testing | Intermediate | Bug isolation, unit tests, integration tests |
| 05 | Documentation | Intermediate | JSDoc, README, ADRs, changelogs |
| 06 | DevOps & CI/CD | Intermediate–Advanced | GitHub Actions, `-p` mode, pipelines |
| 07 | MCP Integrations | Advanced | GitHub MCP, DB MCP, Web MCP |
| 08 | Skills & Hooks | Advanced | Markdown Skills, BeforeTool hooks, middleware |
| 09 | Multi-Agent Workflows | Advanced | Async subagents, orchestration, parallel tasks |
| 10 | Data Analysis | Intermediate | CSV, JSON, SQL analysis |
| 11 | System Administration | Intermediate–Advanced | Infra, cloud, log parsing |
| 12 | Content & Research | Beginner | Web search grounding, summaries, writing |
| 13 | Security Auditing | Advanced | SAST, dependency scanning, secrets detection |
| 14 | GEMINI.md Templates | All Levels | Project-specific context files |

---

## 📖 How to Use This Repository

Each use-case folder contains:
- **`README.md`** — Explanation of the use case and when to use it
- **`prompt.md`** — Ready-to-run example prompts
- **`example/`** — Sample files and scripts demonstrating the workflow
- **`output/`** *(where applicable)* — Sample agent output for reference

---

## 🔑 Key Differences from Gemini CLI

| Concept | Gemini CLI | Antigravity CLI |
|---------|-----------|-----------------|
| Command | `gemini` | `agy` |
| Non-interactive | `gemini --headless "..."` | `agy -p "..."` |
| Structured output | — | `agy -p "..." --output-format json` |
| Auth | `gemini auth login` | Antigravity 2.0 app |
| Extensions | `gemini extensions install` | `agy plugin install` |
| Custom commands | `~/.gemini/commands/*.toml` | `.agents/skills/*.md` (Skills) |
| Inspect context | — | `agy inspect` |
| Monitor agents | — | `/agents` in TUI |
| Settings | `settings.json` | Unified profile + MCP config |
| API key env var | `GEMINI_API_KEY` | `ANTIGRAVITY_API_KEY` |
| Built with | Node.js | Go (faster, async-native) |

---

## 🔗 Resources

- [Official Antigravity CLI Docs](https://antigravity.google/cli/)
- [Antigravity 2.0 App](https://antigravity.google)
- [Model Context Protocol (MCP)](https://modelcontextprotocol.io/)
- [Migrate from Gemini CLI](https://antigravity.google/docs/migrate)
- [Google Codelab: Hands-on with Antigravity CLI](https://codelabs.developers.google.com/antigravity-cli)

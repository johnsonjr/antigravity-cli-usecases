# Antigravity CLI — Learning Roadmap

> A structured path from zero to expert, with recommended use cases at each stage.

---

## Stage 1: Foundation (Days 1–3)
**Goal:** Install `agy`, run first prompts, understand GEMINI.md and context injection.

### Learn
- [ ] Install Antigravity CLI and authenticate via the 2.0 app
- [ ] Understand `GEMINI.md` and `/init`
- [ ] Learn `@file` context injection
- [ ] Learn `agy -p "..."` for one-shot mode
- [ ] Run `agy inspect` to understand your session context

### Practice
- [ ] Explore an existing project with `agy`
- [ ] Generate a README with `agy -p "Generate a complete README.md for this project" > README.md`
- [ ] Ask agy to explain a confusing piece of code

### Sections
- [00 Getting Started](../00_getting_started/)
- [01 Codebase Exploration](../01_codebase_exploration/)

---

## Stage 2: Daily Developer (Days 4–10)
**Goal:** Integrate agy into your daily development workflow.

### Learn
- [ ] Effective code generation prompts
- [ ] Debugging with agy
- [ ] Test generation workflows
- [ ] Documentation automation with `agy -p`

### Practice
- [ ] Use `/plan` before implementing every new feature
- [ ] Generate unit tests: `agy -p "Generate Jest tests for @src/services/user.ts"`
- [ ] Let agy debug a real bug you're stuck on
- [ ] Auto-generate JSDoc: `agy -p "Add JSDoc to all exports in @src/services/"`

### Sections
- [02 Code Generation](../02_code_generation/)
- [04 Debugging & Testing](../04_debugging_testing/)
- [05 Documentation](../05_documentation/)

---

## Stage 3: Code Quality Champion (Days 11–20)
**Goal:** Use agy for automated code quality and team standardization.

### Learn
- [ ] Effective code review with `git diff | agy -p "..."`
- [ ] Large-scale refactoring via `/agent`
- [ ] GEMINI.md for team conventions
- [ ] `agy -p` in CI/CD pipelines

### Practice
- [ ] Review your last 3 PRs with agy — compare to human review
- [ ] Dispatch a large refactor: `/agent "Migrate @src/services/ callbacks to async/await. Run tests after each file."`
- [ ] Create a team GEMINI.md with coding standards
- [ ] Add an `agy -p` step to your CI pipeline

### Sections
- [03 Code Review & Refactoring](../03_code_review_refactoring/)
- [06 DevOps & CI/CD](../06_devops_cicd/)
- [14 GEMINI.md Templates](../14_gemini_md_templates/)

---

## Stage 4: Power User (Days 21–35)
**Goal:** Connect agy to external systems and create reusable Skills.

### Learn
- [ ] MCP server setup (`~/.gemini/config/mcp_config`)
- [ ] Creating Markdown Skills (`.agents/skills/*.md`)
- [ ] Hooks for safety and enrichment
- [ ] Data analysis pipelines with `agy -p --output-format json`

### Practice
- [ ] Connect GitHub MCP and manage issues from the terminal
- [ ] Create 3 custom Skills (`/review`, `/standup`, `/changelog`)
- [ ] Add a `BeforeTool` hook for safety
- [ ] Analyze a dataset: `cat data.csv | agy -p "Analyze and find key insights"`

### Sections
- [07 MCP Integrations](../07_mcp_integrations/)
- [08 Skills & Hooks](../08_skills_hooks/)
- [10 Data Analysis](../10_data_analysis/)

---

## Stage 5: Agentic Architect (Days 36+)
**Goal:** Design and orchestrate multi-agent async workflows.

### Learn
- [ ] Native `/agent` and `/agents` commands
- [ ] Parallel subagent patterns
- [ ] Sequential pipelines with `--output-format json`
- [ ] Security auditing automation

### Practice
- [ ] Implement a full feature using parallel subagents
- [ ] Dispatch an overnight codebase migration: `/agent "Migrate all 200 routes to TypeScript..."`
- [ ] Build a weekly security audit CI/CD pipeline
- [ ] Create a pipeline that chains 3 agents with JSON output

### Sections
- [09 Multi-Agent Workflows](../09_multiagent_workflows/)
- [11 System Administration](../11_system_administration/)
- [13 Security Auditing](../13_security_auditing/)

---

## Recommended Reading Order

```
00 → 01 → 02 → 04 → 05 → 14 → 03 → 06 → 07 → 08 → 10 → 12 → 11 → 13 → 09
```

---

## Skill Assessment

| You can do this | Your level |
|-----------------|-----------|
| Run `agy inspect` and understand the output | Stage 1 |
| Generate tests with `agy -p` | Stage 2 |
| Review a PR automatically via CI | Stage 3 |
| Query a database using natural language via MCP | Stage 4 |
| Dispatch 3+ parallel `/agent` tasks | Stage 5 |

---

## Coming from Gemini CLI?

```bash
# One-time migration
agy plugin import gemini
```

Then verify:
```bash
agy inspect
```

Key things to update:
- `gemini --headless "..."` → `agy -p "..."`
- `~/.gemini/commands/*.toml` → `.agents/skills/*.md`
- `GEMINI_API_KEY` → `ANTIGRAVITY_API_KEY`
- MCP config in `settings.json` → `~/.gemini/config/mcp_config`

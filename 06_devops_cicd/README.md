# 06 — DevOps & CI/CD Integration

> **Skill Level:** Intermediate–Advanced  
> **Best for:** GitHub Actions, automated pipelines, one-shot `agy -p` scripts, deployment automation

## When to Use This
- Integrating Antigravity CLI into your CI/CD pipeline
- Automating code reviews on pull requests
- Running non-interactive `agy -p` commands in scripts
- Generating infrastructure-as-code from descriptions

---

## Core Workflows

### 1. Automated PR Code Review via GitHub Actions

Create `.github/workflows/agy-review.yml`:
```yaml
name: Antigravity CLI Code Review

on:
  pull_request:
    types: [opened, synchronize]

jobs:
  review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: Install Antigravity CLI
        run: curl -fsSL https://antigravity.google/cli/install.sh | bash

      - name: Run AI Code Review
        env:
          ANTIGRAVITY_API_KEY: ${{ secrets.ANTIGRAVITY_API_KEY }}
        run: |
          git diff origin/main...HEAD | \
          ~/.local/bin/agy -p "Review this diff for bugs, security issues, and code quality. Format as GitHub PR comment markdown."
```

---

### 2. One-Shot (`agy -p`) Scripts for Automation

```bash
# Generate a changelog from git history
git log --oneline v1.0.0..HEAD | agy -p "Generate a CHANGELOG.md entry from these commits using Keep a Changelog format"

# Bulk JSDoc: add docs to all modified TypeScript files
git diff --name-only HEAD~1 | grep '\.ts$' | xargs -I{} agy -p "Add JSDoc comments to all exported functions in @{}"

# Summarize a log file
cat /var/log/app.log | agy -p "Summarize errors in this log and identify the most frequent issues"

# Structured JSON output for tooling
git diff main...HEAD | agy -p "List all changed files and their risk level as JSON" --output-format json
```

---

### 3. Generate Dockerfile

```
Generate a production-ready Dockerfile for this Node.js application:
- Multi-stage build (builder + production)
- Non-root user for security
- Minimal final image (distroless or alpine)
- Proper .dockerignore
- Health check instruction
```

---

### 4. Generate GitHub Actions Workflow

```
Generate a complete GitHub Actions CI/CD workflow for this Node.js project:
- Runs on push to main and on PRs
- Jobs: lint → test (with coverage) → build → docker push
- Fails if coverage drops below 80%
- Pushes Docker image to GitHub Container Registry on merge to main
- Uses caching for node_modules
```

---

### 5. Terraform / Infrastructure Generation

```
Generate Terraform configuration for an AWS deployment:
- ECS Fargate for the application (read @Dockerfile for container config)
- RDS PostgreSQL database (multi-AZ)
- Application Load Balancer
- VPC with public/private subnets
- Secrets Manager for environment variables
- CloudWatch for logging
```

---

### 6. Deployment Health Check Script

```
Write a bash script that:
1. Deploys the app with `kubectl apply -f k8s/`
2. Waits for the deployment to be ready
3. Runs smoke tests against the new deployment
4. Rolls back automatically if smoke tests fail
5. Sends a Slack notification with the result
```

---

## Tips
- Set `ANTIGRAVITY_API_KEY` as a CI/CD secret — never commit it
- Use `agy -p "..."` (not `agy --headless`) for all automated/non-interactive usage
- Add `--output-format json` for machine-readable output in pipelines
- Add `GEMINI.md` to your repo so CI context is rich and consistent

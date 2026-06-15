# 06 — DevOps & CI/CD Prompts

## Automated PR Review (Shell)
```bash
# Review current branch vs main
git diff main...HEAD | agy -p "Review this diff. Format as structured Markdown PR review with severity ratings."

# JSON output for CI tooling
git diff main...HEAD | agy -p "Review this PR diff. Output JSON: [{severity, file, line, category, description}]" --output-format json
```

## Generate a GitHub Actions CI/CD Pipeline
```
Generate a complete GitHub Actions CI/CD workflow for this Node.js project:
- Triggers: push to main, all pull requests
- Jobs: lint → test (with coverage) → build → docker push
- Fail if coverage < 80%
- Push Docker image to GitHub Container Registry on merge to main
- Use caching for node_modules
```

## Bulk JSDoc on Modified Files (CI)
```bash
git diff --name-only origin/main...HEAD | grep '\.ts$' | while read f; do
  agy -p "Add comprehensive JSDoc to all exported functions in @$f. Do not change implementation."
done
```

## Generate CHANGELOG (One-Shot)
```bash
git log --oneline v1.0.0..HEAD | agy -p "Generate CHANGELOG.md entry using Keep a Changelog format."
```

## Generate Dockerfile
```
Generate a production-ready multi-stage Dockerfile for this Node.js app:
- Stage 1 (builder): install deps, compile TypeScript
- Stage 2 (production): minimal alpine/distroless, non-root user, health check
Also generate an optimized .dockerignore
```

## Generate Kubernetes Manifests
```
Generate production-ready Kubernetes manifests for this app:
- Deployment (3 replicas, readiness/liveness probes)
- HorizontalPodAutoscaler (2–10 replicas, 70% CPU)
- Service (ClusterIP)
- Ingress with TLS (cert-manager annotation)
- ConfigMap + ExternalSecret
- PodDisruptionBudget
```

## Infrastructure as Code (Terraform)
```
Generate Terraform for an AWS deployment:
- ECS Fargate (read @Dockerfile for container spec)
- RDS PostgreSQL (multi-AZ)
- Application Load Balancer
- VPC (public/private subnets)
- Secrets Manager for env vars
- CloudWatch log groups
```

## Log Analysis (One-Shot)
```bash
tail -n 1000 /var/log/app.log | agy -p "Summarize errors and identify the most frequent issues. Output as Markdown report."
```

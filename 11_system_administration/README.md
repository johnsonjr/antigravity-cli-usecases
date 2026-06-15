# 11 — System Administration

> **Skill Level:** Intermediate–Advanced

## Core Workflows

### 1. Kubernetes Debugging
```
My pod is crash-looping:
[paste: kubectl describe pod my-app-pod-xxx]
[paste: kubectl logs my-app-pod-xxx --previous]
Diagnose and give me the exact commands to fix it.
```

### 2. Log Analysis (One-Shot)
```bash
top -b -n 1 | agy -p "Analyze resource usage. Identify processes consuming excessive CPU/memory. Suggest fixes."
```
```bash
tail -n 1000 /var/log/nginx/access.log | agy -p "Top 10 endpoints, top 10 IPs, error rates, suspicious patterns."
```

### 3. Database Backup Script
```
Write a bash backup script that:
1. pg_dump → compressed .sql.gz with today's date
2. Uploads to S3 (uses AWS CLI)
3. Deletes local backups older than 7 days, S3 backups older than 90 days
4. Sends Slack notification ($SLACK_WEBHOOK) on success/failure
5. Uses set -euo pipefail, logs to /var/log/db-backup.log
```

### 4. Dispatch as Background Subagent
```
/agent "Analyze all log files in /var/log/ for error patterns over the last 24 hours. Generate a report in reports/system-health.md with critical issues prioritized. Alert if any service has error rate > 5%."
```

### 5. Generate Kubernetes Manifests
```
Generate production-ready Kubernetes manifests for a Node.js API:
- Deployment (3 replicas, readiness + liveness probes, resource limits)
- HPA: 2–10 replicas at 70% CPU
- Service: ClusterIP
- Ingress: TLS with cert-manager
- ExternalSecret, PodDisruptionBudget
```

### 6. Server Hardening Script
```
Generate a Ubuntu 22.04 hardening script:
- UFW firewall (allow SSH/HTTP/HTTPS)
- SSH hardening (disable root, disable passwords, port 2222)
- fail2ban setup
- Automatic security updates
- Non-root sudo user named 'deploy'
Include rollback instructions for each step.
```

### 7. Cloud Cost Analysis (One-Shot)
```bash
cat aws-costs.csv | agy -p "Analyze AWS costs. Find: top 5 expensive services, >20% MoM increases, unused resources. Provide specific cost-saving recommendations with estimated savings."
```

### 8. Infrastructure Generation (Structured Output)
```bash
agy -p "Generate a Terraform plan for AWS ECS Fargate deployment with RDS PostgreSQL. Output as JSON." --output-format json
```

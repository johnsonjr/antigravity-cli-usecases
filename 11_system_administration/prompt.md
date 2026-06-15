# 11 — System Administration Prompts

## Kubernetes Debugging
```
My pod is crash-looping. Diagnose and fix it:
[paste: kubectl describe pod my-app-pod-xxx]
[paste: kubectl logs my-app-pod-xxx --previous]
```

## System Performance Analysis (One-Shot)
```bash
top -b -n 1 | agy -p "Analyze resource usage. Identify excessive consumers. Suggest fixes."
vmstat 1 5 | agy -p "Analyze vmstat. Is there memory pressure? I/O bottleneck? Explain what you see."
```

## Log Analysis (One-Shot)
```bash
tail -n 5000 /var/log/app.log | agy -p "Top 10 errors, error rate by hour, suspicious spikes, services with most errors."
```

## Background System Audit (Subagent)
```
/agent "Analyze all log files in /var/log/ for the last 24 hours. Generate reports/system-health.md with prioritized critical issues. Flag any service with error rate > 5%."
```

## Generate Kubernetes Manifests
```
Generate production-ready Kubernetes YAML for a Node.js API:
- Deployment: 3 replicas, readiness + liveness probes, resource limits
- HPA: 2–10 replicas at 70% CPU
- Service: ClusterIP
- Ingress: TLS with cert-manager annotation
- ExternalSecret, PodDisruptionBudget
```

## Database Backup Script
```
Write a bash backup script:
1. pg_dump → .sql.gz with today's date
2. Upload to S3 ($BACKUP_BUCKET)
3. Delete local backups > 7 days, S3 backups > 90 days
4. Slack notification ($SLACK_WEBHOOK) on success/failure
5. set -euo pipefail, log to /var/log/db-backup.log
```

## Server Hardening
```
Generate a Ubuntu 22.04 hardening script:
- UFW: allow SSH/HTTP/HTTPS only
- SSH: disable root, disable passwords, port 2222
- fail2ban, automatic security updates
- Non-root sudo user 'deploy'
Include rollback steps for each action.
```

## Cloud Cost Analysis (One-Shot)
```bash
cat aws-costs.csv | agy -p "Find: top 5 expensive services, >20% MoM increases, unused resources. Give specific saving recommendations with estimated amounts."
```

## Cron Audit
```
Analyze these cron jobs (paste `crontab -l` output):
1. Describe each in plain English
2. Flag timing conflicts
3. Flag jobs running too frequently
4. Add logging to jobs with no output redirect
Output the improved crontab.
```

# 12 — Content & Research

> **Skill Level:** Beginner  
> **Best for:** Web-grounded research, content generation, summarization, technical writing

## Core Workflows

### 1. Web-Grounded Research

```
Search the web for best practices for implementing distributed rate limiting in 2025.
After researching, implement the best approach for our Express app in @src/middleware/rateLimiter.ts.
```

### 2. Compare Technologies

```
Compare for our team of 3 engineers on AWS:
1. Apache Kafka
2. RabbitMQ
3. AWS SQS

Evaluate: throughput, latency, operational complexity, cost, ecosystem.
Make a concrete recommendation.
```

### 3. Summarize Long Documents (One-Shot)

```bash
cat long-spec.txt | agy -p "Summarize in 5 bullets: key points, decisions made, open questions, action items with owners."
```

### 4. Fetch and Summarize a URL

```
Fetch https://github.com/org/repo/issues/1234 and summarize:
- The problem
- Proposed solutions discussed
- Current consensus
- Whether we need to take action
```

### 5. Technical Blog Post (Background Subagent)

```
/agent "Write a technical blog post: 'Building a Real-Time Notification System with WebSockets and Redis'. Base it on @src/websocket/ and @src/notifications/. Include: hook intro, Mermaid architecture diagram, code examples, performance notes. ~1500 words. Target: senior backend devs. Save to posts/websocket-notification.md"
```

### 6. Write a Technical RFC

```
Write an RFC for adopting GraphQL in our API layer.
Current REST pain points: look at @src/routes/ for examples.
Include: Problem Statement, Proposed Solution, Alternatives, Migration Strategy, Risks, Success Metrics.
```

### 7. Meeting Notes → Action Items (One-Shot)

```bash
cat meeting-transcript.txt | agy -p "Extract: decisions made (with rationale), action items (owner, due date), open questions, blockers. Format as structured Markdown."
```

### 8. Structured Research Output

```bash
agy -p "Research the top 5 JavaScript bundlers in 2025. Compare: performance, ecosystem, config complexity. Output as JSON comparison table." --output-format json
```

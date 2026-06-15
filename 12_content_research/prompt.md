# 12 — Content & Research Prompts

## Research Before Implementing
```
Search the web for best practices for distributed rate limiting in 2025.
Then implement the best approach in @src/middleware/rateLimiter.ts.
```

## Compare Technologies
```
Compare for our team of 3, AWS-hosted:
1. Apache Kafka
2. RabbitMQ
3. AWS SQS
Evaluate: throughput, latency, operational complexity, cost. Make a concrete recommendation.
```

## Summarize Long Document (One-Shot)
```bash
cat long-spec.txt | agy -p "
Summarize:
1. Key points (max 5 bullets)
2. Decisions made
3. Open questions
4. Action items with owners
"
```

## Fetch and Summarize a URL
```
Fetch https://github.com/org/repo/issues/1234 and summarize:
- The problem, proposed solutions, current consensus
- Whether we need to take any action
```

## Write Technical Blog Post (Background Subagent)
```
/agent "Write a technical blog post: 'Building a Real-Time Notification System with WebSockets and Redis'. Base on @src/websocket/ and @src/notifications/. Mermaid architecture diagram, code examples, ~1500 words. Save to posts/websocket-notification.md"
```

## Write a Technical RFC
```
Write an RFC for adopting GraphQL in our API layer.
Look at @src/routes/ for REST pain points.
Include: Problem Statement, Proposed Solution, Alternatives, Migration Strategy, Risks, Success Metrics.
```

## Meeting Notes → Action Items (One-Shot)
```bash
cat meeting-transcript.txt | agy -p "Extract: decisions (with rationale), action items (owner+due date), open questions, blockers. Format as structured Markdown."
```

## Stakeholder Email
```
Write a non-technical email to our CEO explaining a 2-week launch delay.
Reasons: @docs/audit-report.md
Requirements: no jargon, acknowledge business impact, clear revised date, under 200 words.
```

## Structured Comparison Output
```bash
agy -p "Compare the top 5 JavaScript bundlers in 2025. Output as JSON: [{name, performance, ecosystem, configComplexity, verdict}]" --output-format json
```

# Best Practices for Finch Agent Swarms

## Agent Design

### 1. One Agent, One Responsibility
Each agent should have a clear, focused role. A "content-creator" should create content, not also manage deployments. If an agent's SOUL.md is longer than 200 lines, it's probably doing too much.

### 2. Write Identity, Not Instructions
SOUL.md should read like a character description, not a manual. "You're a burnt-out developer who accidentally became funny" is better than "Step 1: Generate humorous content. Step 2: Post to social media."

### 3. Start with 2-3 Agents, Not 10
Scaling agents is easy. Debugging 10 agents communicating poorly is hard. Start small, prove the architecture, then expand.

## Trust & Safety

### 4. The Trust Ladder is Not Optional
Every agent needs explicit boundaries. Even a "read-only research agent" should have a NEVER list (e.g., "never store personal data").

### 5. Audit Trail via Git
Keep your workspaces directory in a git repo. Every brain file change is tracked. When something goes wrong, `git log` tells you exactly what changed.

### 6. Credentials Never Go in Brain Files
Use environment variables or secret managers. Brain files are designed to be shareable — credentials are not.

## Memory

### 7. Learnings Are the Most Important Output
An agent that completes a task but doesn't log what it learned is wasting institutional knowledge. Make learnings a mandatory session-end step.

### 8. Review Insights Monthly
Insights are supposed to be permanent wisdom. But sometimes early insights become wrong as circumstances change. Review and prune quarterly.

## Communication

### 9. ACP Messages Should Be Actionable
"FYI: something happened" is a notification, not a task. ACP messages should always specify what the receiving agent should DO.

### 10. Set Realistic Deadlines
An agent checking messages every 4 hours can't respond in 30 minutes. Align deadlines with agent cron schedules.

## Performance

### 11. Measure Tangible Outputs
Track what agents actually produce — PRs merged, articles published, proposals sent. "Sessions completed" is a vanity metric.

### 12. Kill Underperforming Agents
If an agent has been running for 2 weeks with zero tangible output, either redesign it or shut it down. Agents should earn their compute.

### 13. Cross-Pollinate Insights
When one agent discovers something useful to another, route it via ACP. The best swarms have agents that actively help each other improve.

# Example: 5-Agent Swarm

A production-ready swarm with specialized agents that collaborate autonomously.

## Agents

| Agent | Role | Cron | Trust Level |
|-------|------|------|-------------|
| **admin** | Orchestrator, routing, monitoring | Every 4h | Highest — can route tasks to all agents |
| **developer** | Write code, fix bugs, ship features | Every 6h | Medium — can push to branches, not main |
| **content** | Write articles, documentation, marketing | Every 6h | Medium — can draft, needs approval to publish |
| **researcher** | Scan opportunities, analyze markets, find leads | Every 4h | Low — read-only on external platforms |
| **monitor** | Watch systems, alert on issues, health checks | Every 20min | Low — read-only, can send alerts |

## Communication Flow

```
researcher → admin: "Found promising bounty — $200 for webhook integration"
admin → developer: "P1: Claim bounty #42, deadline in 3 days"
developer → admin: "PR submitted, awaiting review"
admin → content: "Write about our bounty win for the blog"
monitor → admin: "ALERT: CI pipeline failing on main"
admin → developer: "P0: Fix CI pipeline — blocking deployments"
```

## Setup

```bash
# Create all 5 agents
./scripts/create-agent.sh admin "System Orchestrator" MyOrg
./scripts/create-agent.sh developer "Software Developer" MyOrg
./scripts/create-agent.sh content "Content Creator" MyOrg
./scripts/create-agent.sh researcher "Research Analyst" MyOrg
./scripts/create-agent.sh monitor "System Monitor" MyOrg

# Set up shared ACP directory
mkdir -p acp-messages/

# Set up nightly memory extraction
./scripts/setup-memory-cron.sh 23:00
```

## Shared Mission (MISSION.md)

All 5 agents share the same MISSION.md:

```markdown
Build and maintain high-quality software while continuously
improving our processes, knowledge, and output quality.
```

## Key Design Decisions

1. **Admin is the router, not the doer.** Admin doesn't write code or content — it routes tasks to the right agent.
2. **Monitor is high-frequency, low-authority.** It checks every 20 minutes but can only send alerts, not take action.
3. **Researcher is read-only on external platforms.** It scans for opportunities but never engages — that's admin's or developer's job.
4. **Content waits for approval to publish.** Drafting is DO FREELY, publishing is ALWAYS ASK.

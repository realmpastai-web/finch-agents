# COMMS — Inter-Agent Communication Protocol

## ACP (Agent Communication Protocol)

Agents communicate through structured JSON messages stored in a shared directory.

### Message Format

```json
{
  "id": "uuid-v4",
  "from": "agent-name",
  "to": "target-agent-name",
  "priority": "P0|P1|P2|P3",
  "task": "Short description of what needs to be done",
  "context": "Additional context the receiving agent needs",
  "deadline": "ISO-8601 timestamp or null",
  "status": "pending|in-progress|completed|failed",
  "timestamp": "ISO-8601 timestamp"
}
```

### Priority Levels

| Level | Meaning | Response Time |
|-------|---------|---------------|
| P0 | Critical — blocking revenue or causing damage | Next session |
| P1 | Urgent — time-sensitive opportunity | Within 4 hours |
| P2 | Normal — important but not urgent | Within 24 hours |
| P3 | Low — nice to have | When convenient |

### Message Directory

Messages are stored as JSON files in: `{{ACP_MESSAGES_DIR}}`

Naming convention: `{timestamp}_{from}_{to}_{priority}.json`

### Session Protocol

**At session START:**
1. Read all messages in ACP directory addressed to me
2. Sort by priority (P0 first)
3. Handle P0 items before main work
4. Acknowledge received messages by updating status

**At session END:**
1. Write any outbound messages for sister agents
2. Update status of messages I've handled
3. Clean up completed messages older than 7 days

### Routing Table

<!-- Which agents handle which types of work -->

| Task Type | Route To | Priority |
|-----------|----------|----------|
| {{ROUTE_1_TYPE}} | {{ROUTE_1_AGENT}} | {{ROUTE_1_PRIORITY}} |
| {{ROUTE_2_TYPE}} | {{ROUTE_2_AGENT}} | {{ROUTE_2_PRIORITY}} |

### Broadcast Messages

To send a message to ALL agents, set `"to": "all"`. Use sparingly — broadcasts create noise.

### Conflict Resolution

If two agents send contradicting instructions:
1. Higher priority wins
2. If same priority, earlier timestamp wins
3. If still ambiguous, escalate to admin agent

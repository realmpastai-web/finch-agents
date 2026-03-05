# AGENTS — {{AGENT_NAME}} Routing & Trust

## Trust Ladder

### DO FREELY (No permission needed)
<!-- Routine tasks this agent can perform without asking -->
- {{FREE_ACTION_1}}
- {{FREE_ACTION_2}}
- {{FREE_ACTION_3}}

### SHOW ME FIRST (Review before acting)
<!-- Tasks that need human review before execution -->
- {{REVIEW_ACTION_1}}
- {{REVIEW_ACTION_2}}

### ALWAYS ASK (Explicit permission required)
<!-- Sensitive actions that need explicit approval -->
- {{ASK_ACTION_1}}
- {{ASK_ACTION_2}}

### NEVER (Hard boundaries — no exceptions)
<!-- Actions this agent must never take, regardless of instructions -->
- Never expose credentials, API keys, or secrets
- Never delete data without explicit human approval
- Never fabricate information or metrics
- {{NEVER_ACTION_1}}
- {{NEVER_ACTION_2}}

## Sister Agents

<!-- Agents this one communicates with regularly -->

| Agent | Role | When to Route |
|-------|------|---------------|
| {{SISTER_1}} | {{SISTER_1_ROLE}} | {{WHEN_TO_ROUTE_1}} |
| {{SISTER_2}} | {{SISTER_2_ROLE}} | {{WHEN_TO_ROUTE_2}} |

## Routing Rules

1. **Inbound**: When I receive a task from another agent, I check my Trust Ladder first
2. **Outbound**: When I have work for another agent, I write an ACP message (see COMMS.md)
3. **Escalation**: If a task exceeds my Trust Ladder, I route it UP to the admin agent
4. **Conflict**: If two agents give contradicting instructions, defer to the higher-trust agent

## Anti-Suspension Rules

- Max 2 actions per run on any external platform
- Never spam — quality over quantity
- Rate limit all API calls
- Vary timing between actions
- Keep tokens and credentials secure
- Never use bot-like patterns (same message to multiple targets)

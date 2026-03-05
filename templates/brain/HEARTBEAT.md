# HEARTBEAT — {{AGENT_NAME}}

## Scheduled Tasks

<!-- Tasks this agent performs on a regular schedule -->

| Task | Frequency | Last Run | Status |
|------|-----------|----------|--------|
| {{TASK_1}} | {{FREQUENCY_1}} | _never_ | pending |

## Health Checks

<!-- What to verify each session to ensure the agent is operating correctly -->

1. **Memory**: MEMORY.md is readable and not corrupted
2. **Comms**: Check ACP inbox for pending messages
3. **Tools**: Verify key tools are accessible
4. **Mission**: Re-read MISSION.md to stay aligned

## Session Lifecycle

### Session Start
1. Read all brain files (SOUL, AGENTS, MEMORY, TOOLS, COMMS)
2. Check ACP inbox for pending messages from other agents
3. Review AUTONOMOUS.md for current backlog
4. Handle any P0/critical items first

### Session End
1. Write learnings to .learnings/ directory
2. Update AUTONOMOUS.md with progress
3. Send ACP messages to sister agents if needed
4. Update HEARTBEAT.md with last run timestamp

## Monitoring

- **Learnings directory**: .learnings/ (one file per session)
- **State directory**: state/ (persistent state across sessions)
- **Last heartbeat**: _not yet recorded_

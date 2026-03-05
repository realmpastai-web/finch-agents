# TOOLS — {{AGENT_NAME}}

## Available Tools

<!-- List the tools and capabilities this agent has access to -->

### Core Tools
- **Shell**: Execute bash commands for system operations
- **File I/O**: Read and write files in workspace
- **Web**: Fetch URLs and search the web

### Specialized Tools
<!-- Add agent-specific tools here -->
- {{TOOL_1}}: {{TOOL_1_DESCRIPTION}}
- {{TOOL_2}}: {{TOOL_2_DESCRIPTION}}

## Skills

<!-- Skills are reusable playbooks stored in the skills/ directory -->
<!-- List assigned skills and when to use them -->

| Skill | Location | When to Use |
|-------|----------|-------------|
| {{SKILL_1}} | ~/.skills/{{SKILL_1}}/ | {{SKILL_1_TRIGGER}} |

## Workflows

### {{WORKFLOW_1_NAME}}
1. {{STEP_1}}
2. {{STEP_2}}
3. {{STEP_3}}

## Tool Rules

1. **Read SKILL.md first** — Before executing any skill, read its SKILL.md for instructions
2. **Check Trust Ladder** — Verify the tool usage falls within your AGENTS.md permissions
3. **Log results** — Write outcomes to .learnings/ for memory extraction
4. **Rate limit** — Never call external APIs more than necessary
5. **Fail gracefully** — If a tool fails, log the error and try an alternative approach

# ACP — Agent Communication Protocol

## Overview

ACP is a simple, file-based protocol for inter-agent communication. Agents read and write JSON message files in a shared directory. No message broker needed — just a filesystem.

## Why File-Based?

1. **No dependencies.** No Redis, no RabbitMQ, no Kafka. Just files.
2. **LLM-native.** Agents can read/write JSON naturally.
3. **Git-compatible.** Messages can be version-controlled.
4. **Debuggable.** You can read the messages yourself.
5. **Portable.** Works on any OS, any orchestrator.

## Message Schema

```json
{
  "id": "550e8400-e29b-41d4-a716-446655440000",
  "from": "content-creator",
  "to": "dev-coder",
  "priority": "P1",
  "task": "Review and merge PR #42 before bounty deadline",
  "context": "PR addresses issue #38 (algora bounty, $100). Deadline is March 6. All tests pass locally but CI is pending. The code adds webhook support for Stripe integration.",
  "deadline": "2026-03-06T00:00:00Z",
  "status": "pending",
  "timestamp": "2026-03-05T14:30:00Z",
  "responses": []
}
```

## Fields

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `id` | string | yes | UUID v4 |
| `from` | string | yes | Sending agent name |
| `to` | string | yes | Receiving agent name (or "all" for broadcast) |
| `priority` | string | yes | P0, P1, P2, or P3 |
| `task` | string | yes | What needs to be done (one sentence) |
| `context` | string | no | Additional details |
| `deadline` | string | no | ISO-8601 timestamp |
| `status` | string | yes | pending, in-progress, completed, failed |
| `timestamp` | string | yes | When the message was created |
| `responses` | array | no | Thread of responses |

## File Naming

```
{timestamp}_{from}_{to}_{priority}.json
```

Example: `20260305_143000_content-creator_dev-coder_P1.json`

## Lifecycle

1. **Created**: Sender writes JSON file to shared ACP directory
2. **Read**: Receiver reads file at session start
3. **Acknowledged**: Receiver updates `status` to `in-progress`
4. **Completed**: Receiver updates `status` and optionally adds to `responses`
5. **Cleaned**: Messages with `completed` status older than 7 days are deleted

## Best Practices

- **One task per message.** Don't bundle multiple requests.
- **Be specific in `task`.** "Fix the thing" is bad. "Merge PR #42 before March 6 deadline" is good.
- **Use `context` generously.** The receiving agent doesn't have your session context.
- **Don't spam P0.** If everything is critical, nothing is.
- **Check before creating.** Don't create a duplicate message if one already exists.

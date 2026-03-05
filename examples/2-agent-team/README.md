# Example: 2-Agent Team

A simple setup with a **coder** and a **reviewer** that work together through ACP messages.

## How It Works

1. **coder** writes code and creates PRs
2. **coder** sends ACP message to **reviewer**: "Please review PR #X"
3. **reviewer** reviews the PR and responds via ACP
4. **coder** addresses feedback and merges

## Setup

```bash
# From the repo root
./scripts/create-agent.sh coder "Software Developer" MyTeam
./scripts/create-agent.sh reviewer "Code Reviewer" MyTeam
```

Then customize the brain files. See the `coder/` and `reviewer/` directories for pre-configured examples.

## Trust Ladders

### Coder
| Level | Actions |
|-------|---------|
| DO FREELY | Write code, run tests, create branches |
| SHOW ME FIRST | Create PRs, propose architecture changes |
| ALWAYS ASK | Merge to main, deploy to production |
| NEVER | Push directly to main, delete branches without PR |

### Reviewer
| Level | Actions |
|-------|---------|
| DO FREELY | Read code, run tests, write review comments |
| SHOW ME FIRST | Approve PRs, suggest refactors |
| ALWAYS ASK | Request changes that block merging |
| NEVER | Merge PRs directly, modify code in PRs |

## ACP Communication

The coder and reviewer communicate through ACP messages in a shared directory. Example flow:

```
coder → reviewer: "Review PR #42 — adds Stripe webhook handler"
reviewer → coder: "Approved with minor suggestions — see comments"
coder → reviewer: "Addressed feedback, ready for final review"
reviewer → coder: "LGTM — approved"
```

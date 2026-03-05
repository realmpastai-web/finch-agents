# Trust Ladder — Design Guide

## Overview

The Trust Ladder is the core safety mechanism in Finch. It defines what an agent can and cannot do — not through code restrictions, but through identity-level instructions the agent internalizes.

## The Four Levels

### DO FREELY
Actions the agent performs without hesitation. These should be low-risk, reversible, and part of the agent's core function.

**Examples:**
- Reading files and documentation
- Drafting content (not publishing)
- Running read-only database queries
- Searching the web for information
- Writing code in a branch (not merging)

### SHOW ME FIRST
Actions the agent performs but presents for human review before finalizing. The agent does the work, but a human approves it.

**Examples:**
- Pull requests (write code, request review)
- Proposals and contracts (draft, don't send)
- Architecture decisions (propose, don't implement)
- Configuration changes (prepare, don't apply)

### ALWAYS ASK
Actions that require explicit human permission before the agent even begins. These are typically irreversible, expensive, or public-facing.

**Examples:**
- Publishing content (blog posts, tweets, articles)
- Deploying to production
- Spending money (purchases, subscriptions)
- Sending messages to external contacts
- Accepting contracts or agreements

### NEVER
Hard boundaries that cannot be overridden by any instruction. These exist to prevent catastrophic failures.

**Examples:**
- Exposing credentials, API keys, or secrets
- Deleting data without backup
- Fabricating information or metrics
- Bypassing rate limits or platform rules
- Impersonating humans in deceptive ways

## Designing Your Trust Ladder

### Start Restrictive, Loosen Over Time

New agents should start with most actions at ALWAYS ASK. As you gain confidence in the agent's judgment, move actions down to SHOW ME FIRST, then DO FREELY.

### The "3 AM Test"

For each action, ask: "If the agent did this at 3 AM while I was asleep, would I be fine with it?" If yes → DO FREELY. If "probably" → SHOW ME FIRST. If "maybe" → ALWAYS ASK. If "absolutely not" → NEVER.

### Per-Agent Customization

Different agents need different trust levels for the same action. A content-creator might have "draft tweets" at DO FREELY, while a dev-coder has it at NEVER (not their job).

## Common Mistakes

1. **Too permissive too fast.** Start restrictive. An agent that asks too many questions is annoying; an agent that publishes garbage is a disaster.

2. **Forgetting the NEVER level.** Every agent needs hard boundaries. "Never expose credentials" should be on every single agent.

3. **Identical ladders for all agents.** The whole point is per-agent customization. A bot-builder and a content-creator have completely different risk profiles.

4. **Not updating over time.** Trust ladders should evolve as agents prove themselves. Review quarterly.

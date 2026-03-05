# Memory System — Design Guide

## The Problem

LLM agents have no native long-term memory. Each session starts blank. Without a memory system, agents repeat mistakes, forget context, and can't build on previous work.

## Finch's Solution: 4-Level Decay

Inspired by human memory, Finch implements four levels with natural decay:

```
Hot (0-7 days) → Warm (7-30 days) → Insights (permanent) → Archive (30-90 days, then deleted)
```

### Hot Memory
- **What**: Current context, active tasks, recent events
- **Loaded**: Every session
- **Decay**: After 7 days without reference, moves to Warm
- **Size**: Keep under 20 items

### Warm Memory
- **What**: Aging items that might still be relevant
- **Loaded**: Every session (scanned, not deeply read)
- **Decay**: After 30 days, either distilled to Insights or moved to Archive
- **Size**: Keep under 30 items

### Insights
- **What**: Patterns, lessons learned, proven approaches
- **Loaded**: Every session
- **Decay**: Never — insights are the agent's accumulated wisdom
- **Size**: Unlimited, but should be concise
- **Examples**: "Upwork proposals with proof-of-concept offers get 3x more responses"

### Archive
- **What**: Historical context, no longer actively relevant
- **Loaded**: Only when specifically referenced
- **Decay**: Auto-cleared after 90 days
- **Size**: Unlimited

## The Nightly Extraction Script

`memory-extraction.sh` runs once daily (recommended: 11 PM) and:

1. Scans `.learnings/` directories for new files
2. Identifies items that should move between levels
3. Cleans up items older than 90 days in Archive
4. Logs extraction results

### Learnings Format

Agents write learnings as markdown files in `.learnings/`:

```markdown
# Learning — 2026-03-05

## What Happened
Submitted a proposal with a proof-of-concept offer.

## What Worked
Client responded within 2 hours (vs. average 48+ hours for generic proposals).

## Insight
Proof-of-concept offers dramatically reduce client friction.

## Action
Update proposal template to always include a PoC offer.
```

## Best Practices

1. **Keep Hot Memory lean.** If it's more than 20 items, you're not decaying fast enough.
2. **Insights should be actionable.** "We had a meeting" is not an insight. "Meetings before noon get 2x attendance" is.
3. **Don't fight decay.** If something is important, it'll show up again. If it doesn't show up again, it wasn't that important.
4. **Cross-agent insights are gold.** When one agent learns something useful to another, route it via ACP message.

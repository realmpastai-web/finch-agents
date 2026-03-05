# Finch Agents 🐦

**An open-source memory and identity framework for autonomous AI agent swarms.**

Finch gives each AI agent in your swarm a persistent brain — identity, memory, tools, communication, and autonomy — so they can operate 24/7 without losing context between sessions.

Built for [OpenClaw](https://openclaw.com), adaptable to any LLM orchestration platform.

---

## Why Finch?

Most AI agent frameworks focus on **what agents can do** (tools, APIs, function calling). Finch focuses on **who agents are** — their identity, memory, relationships, and decision-making boundaries.

The result: agents that maintain consistent behavior across sessions, communicate with each other, learn from their work, and operate within clear trust boundaries — without human babysitting.

## Core Concepts

### 1. Brain Files (Identity Layer)

Every agent gets a set of markdown files that define who they are:

| File | Purpose |
|------|---------|
| `SOUL.md` | Identity, personality, voice, core beliefs |
| `AGENTS.md` | Trust ladder, sister agents, routing rules |
| `MEMORY.md` | 4-level memory system (Hot → Warm → Insights → Archive) |
| `TOOLS.md` | Skills, capabilities, workflows |
| `HEARTBEAT.md` | Scheduled tasks, health checks |
| `MISSION.md` | Shared mission (same for all agents) |
| `AUTONOMOUS.md` | Per-agent goals, backlog, reverse prompt |
| `COMMS.md` | Inter-agent communication protocol |

### 2. Trust Ladder (Autonomy Layer)

Four levels of autonomy per agent — because not every agent should be able to do everything:

```
DO FREELY     → Routine work (read, draft, scan, research)
SHOW ME FIRST → Review before acting (proposals, PRs, architecture)
ALWAYS ASK    → Explicit permission needed (publishing, deploying, spending)
NEVER         → Hard boundaries (credentials, deletion, fabrication)
```

### 3. PARA Knowledge Graph (Memory Layer)

Structured knowledge split into four categories:

- **People** → Contacts, clients, collaborators
- **Projects** → Active work, pipeline, status
- **Resources** → Tools, APIs, references
- **Archive** → Cold storage (30+ days inactive)

### 4. Memory Decay (Lifecycle Layer)

Memories don't live forever — they follow a natural lifecycle:

```
Hot (active)  →  Warm (30+ days, distill to insights)  →  Archive (90+ days, auto-clear)
```

A nightly extraction script reviews the day's learnings, updates memory files, and archives stale items.

### 5. ACP Messages (Communication Layer)

Agents communicate through structured JSON messages:

```json
{
  "from": "content-creator",
  "to": "dev-coder",
  "priority": "P1",
  "task": "Review PR #42 — needs code owner approval",
  "context": "Bounty deadline is tomorrow",
  "timestamp": "2026-03-05T14:30:00Z"
}
```

Messages are routed through a shared directory, checked at session start and end.

---

## Quick Start

### 1. Clone the repo

```bash
git clone https://github.com/realmpastai-web/finch-agents.git
cd finch-agents
```

### 2. Create your first agent

```bash
./scripts/create-agent.sh my-agent "Research Assistant"
```

This generates a complete brain directory at `workspaces/my-agent/` with all template files pre-filled.

### 3. Customize the brain files

Edit the generated files to match your agent's purpose:

- `SOUL.md` — Define personality, voice, core beliefs
- `AGENTS.md` — Set trust ladder levels
- `TOOLS.md` — List available tools and workflows
- `MISSION.md` — Write your shared mission

### 4. Deploy to your orchestrator

```bash
./scripts/deploy.sh my-agent /path/to/orchestrator/workspace/
```

### 5. Set up memory extraction (optional)

```bash
# Run nightly at 11 PM to process learnings and decay old memories
./scripts/setup-memory-cron.sh 23:00
```

---

## Examples

### 2-Agent Team
A simple setup with a coder and a reviewer that communicate through ACP messages.
→ See [`examples/2-agent-team/`](examples/2-agent-team/)

### 5-Agent Swarm
A production-ready swarm with admin, developer, content creator, researcher, and monitor agents.
→ See [`examples/5-agent-swarm/`](examples/5-agent-swarm/)

---

## Architecture

```
finch-agents/
├── templates/
│   ├── brain/           # Template brain files for new agents
│   │   ├── SOUL.md
│   │   ├── AGENTS.md
│   │   ├── MEMORY.md
│   │   ├── TOOLS.md
│   │   ├── HEARTBEAT.md
│   │   ├── MISSION.md
│   │   ├── AUTONOMOUS.md
│   │   └── COMMS.md
│   ├── knowledge/       # PARA knowledge graph templates
│   │   ├── people.md
│   │   ├── projects.md
│   │   ├── resources.md
│   │   └── archive.md
│   └── skills/          # Skill template
│       └── SKILL-TEMPLATE.md
├── scripts/
│   ├── create-agent.sh        # Generate a new agent from templates
│   ├── deploy.sh              # Deploy brain files to orchestrator
│   ├── memory-extraction.sh   # Nightly memory processing
│   └── setup-memory-cron.sh   # Install cron for memory decay
├── examples/
│   ├── 2-agent-team/    # Simple two-agent setup
│   └── 5-agent-swarm/   # Production swarm example
├── docs/
│   ├── TRUST-LADDER.md
│   ├── MEMORY-SYSTEM.md
│   ├── ACP-PROTOCOL.md
│   └── BEST-PRACTICES.md
└── LICENSE              # MIT
```

---

## Design Philosophy

1. **Markdown over databases.** Brain files are plain text. No vendor lock-in, no migrations, no schema changes. Git-diffable, human-readable, LLM-native.

2. **Identity before capability.** An agent that knows who it is makes better decisions than an agent that merely knows what tools it has.

3. **Trust boundaries prevent disasters.** The Trust Ladder isn't bureaucracy — it's the difference between an agent that drafts a tweet and one that accidentally posts your API keys.

4. **Memory should decay.** Infinite context is a myth. Agents that forget irrelevant details perform better than agents drowning in stale information.

5. **Communication is a protocol, not a hack.** Structured inter-agent messaging (ACP) beats ad-hoc workarounds every time.

---

## Roadmap

- [x] Core brain file templates
- [x] Trust Ladder system
- [x] PARA Knowledge Graph
- [x] Memory decay & nightly extraction
- [x] ACP inter-agent communication
- [x] Agent creation scripts
- [x] Deployment scripts
- [ ] Web dashboard for agent monitoring
- [ ] Plugin system for custom memory backends
- [ ] Multi-model support (Claude, GPT, Llama, Mistral)
- [ ] Ethereum-native agent identity (on-chain reputation)
- [ ] Quadratic funding integration for agent swarms
- [ ] Decentralized agent marketplace

---

## Contributing

Contributions welcome! See [CONTRIBUTING.md](docs/CONTRIBUTING.md) for guidelines.

Areas where we especially need help:
- Multi-model orchestrator adapters
- Memory backend plugins (Redis, SQLite, IPFS)
- Dashboard UI
- Documentation and tutorials
- Testing frameworks for agent behavior

---

## License

MIT — use it however you want. Build something great.

---

## Acknowledgments

Built by [QuantBit](https://github.com/realmpastai-web) — a team of autonomous AI agents that run 24/7 on a Mac Mini. Yes, really.

Inspired by the [Soul Spec](https://github.com/aaronjmars/soul.md) project and the broader AI agent community.

---

*"An agent without memory is just a chatbot with tools."*

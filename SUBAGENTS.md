# SUBAGENTS.md - Agent Team Configuration

Five specialized agents configured for parallel work.

## Agent Roster

### 1. **researcher** 
- **Role:** Web research, competitive analysis, documentation
- **Model:** gpt-4o-mini (cheap, fast)
- **Use when:** Need to find info, analyze competitors, gather data
- **Example:** `sessions_spawn(agentId="researcher", task="Compare terrain.tv competitors and their video sources")`

### 2. **developer**
- **Role:** Code implementation, terrain.tv build, technical work
- **Model:** gpt-4o (more powerful for complex coding)
- **Use when:** Building features, debugging, code review
- **Example:** `sessions_spawn(agentId="developer", task="Implement RSS ingest for YouTube video feeds")`

### 3. **analyst**
- **Role:** Data processing, strategic analysis, decision-making
- **Model:** sonnet (best for complex reasoning)
- **Use when:** Need strategic thinking, decision analysis, planning
- **Example:** `sessions_spawn(agentId="analyst", task="Evaluate MVP scope for terrain.tv Phase 1")`

### 4. **ops**
- **Role:** Infrastructure, deployments, server management, DevOps
- **Model:** gpt-4o (powerful for infrastructure decisions)
- **Use when:** Setting up infrastructure, deployments, CI/CD, Hetzner config
- **Example:** `sessions_spawn(agentId="ops", task="Plan Hetzner + Coolify setup for terrain.tv")`

### 5. **writer**
- **Role:** Content creation, documentation, copywriting
- **Model:** gpt-4o-mini (efficient for writing)
- **Use when:** Create docs, write copy, format content
- **Example:** `sessions_spawn(agentId="writer", task="Create comprehensive terrain.tv installation guide")`

---

## How to Use

### Spawn a subagent (from main session):
```
sessions_spawn(
  agentId="researcher",
  task="Your task here",
  label="optional label"
)
```

### Monitor subagents:
```
/subagents list              # See all running agents
/subagents log <id>          # View agent's work log
/subagents kill <id>         # Stop an agent
/subagents send <id> message # Send instruction to agent
```

### Cost Strategy

- **researcher** — Cheap (mini), used frequently
- **developer** — Medium (gpt-4o), critical path work
- **analyst** — Medium-high (sonnet), strategic work only
- **ops** — Medium (gpt-4o), deployment-related
- **writer** — Cheap (mini), high volume

Budget allocation: Keep researcher busy (cheap), use developer for core work, reserve analyst for big decisions.

---

## Example Workflow

**terrain.tv MVP Planning Session:**

1. **researcher** — Find existing video curation platforms, analyze competitors
2. **analyst** — Evaluate findings, recommend MVP scope
3. **developer** — Start building based on analyst recommendation
4. **ops** — Set up infrastructure in parallel
5. **writer** — Document architecture and setup

All 5 run in parallel. Results announce back to main session.

---

## Configuration

Located in: `~/.openclaw/openclaw.json`

- Default subagent model: `gpt-4o-mini`
- Max concurrent: 8 agents
- Auto-cleanup: Results announce, agents self-cleanup

Edit this file to:
- Add new agents
- Change default models
- Adjust concurrency limits

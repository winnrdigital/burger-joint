# Obsidian Vault Setup ✅

Your knowledge base is now organized in Obsidian with proper folder structure and initial notes.

## Vault Location
- **Path:** `/Users/merlinclawbot/Documents/Obsidian Vault`
- **Status:** Default vault set for obsidian-cli
- **Open in Obsidian:** Just open the app — it should load this vault

## Folder Structure

```
Obsidian Vault/
├── Projects/              # Active projects
│   ├── terrain.tv.md
│   └── Agency Work.md
├── Research/              # Research & analysis
├── Daily/                 # Daily logs & ephemeral notes
├── Systems/               # Configuration & infrastructure
│   └── Email Setup.md
├── People/                # Contacts & relationships
│   └── Mike (User).md
├── INDEX.md               # Quick navigation
└── Welcome.md             # Auto-generated
```

## Current Notes Created

### Projects
- **terrain.tv.md** — Video curation platform (full architecture, MVP scope, open questions)
- **Agency Work.md** — (placeholder, create as needed)

### Systems
- **Email Setup.md** — gogcli, 1Password, OAuth, security details

### People
- **Mike (User).md** — User context, projects, interests, needs

### Index
- **INDEX.md** — Quick navigation and folder overview
- **Welcome.md** — Obsidian auto-generated welcome (can delete)

## Using obsidian-cli

### Search
```bash
obsidian-cli search-content "terrain"
```

### Create New Note
```bash
obsidian-cli create "Projects/New Project" --content "# New Project\n\nNotes here..." --open
```

### Move/Rename (Updates Links)
```bash
obsidian-cli move "old/path/note" "new/path/note"
```

### Delete
```bash
obsidian-cli delete "path/note"
```

### Print Default Vault
```bash
obsidian-cli print-default --path-only
```

## Workflow Recommendations

### 1. Session Notes
After each session, create a daily note:
```bash
obsidian-cli create "Daily/2026-02-24" --content "# 2026-02-24\n\n## Completed\n\n## Next Steps\n"
```

### 2. Project Updates
Update `Projects/terrain.tv.md` with progress, decisions, blockers

### 3. Research
Store competitor analysis, plugin reviews, technical findings in `Research/`

### 4. System Documentation
Keep system configurations and setup guides in `Systems/`

### 5. Search & Link
Use wikilinks `[[Projects/terrain.tv]]` to create connections between notes
Obsidian will show a graph of your knowledge

## Integration with OpenClaw

### Linking to Workspace Files
From Obsidian, you can reference OpenClaw workspace docs:
- `/Users/merlinclawbot/.openclaw/workspace/MEMORY.md`
- `/Users/merlinclawbot/.openclaw/workspace/memory/YYYY-MM-DD.md`

(Create symbolic links or copy important context into Obsidian)

### Syncing with Memory System
- **Obsidian (this vault)** → Detailed project docs, research, daily logs
- **MEMORY.md (workspace)** → Curated long-term memory, key decisions
- **memory/*.md (daily logs)** → Session work, raw notes

## Features to Explore

- **Graph View** — See connections between notes
- **Backlinks** — Find notes that reference a note
- **Tags** — `#terrain-theory`, `#agency`, `#tool-eval`
- **Kanban Board** — Project management within Obsidian
- **Dataview** — Query and display notes programmatically
- **Daily Notes** — Auto-create dated notes

## Quick Start

1. **Open Obsidian desktop app** — Should load the vault automatically
2. **View INDEX.md** — See folder structure and quick links
3. **Create new notes** as needed using obsidian-cli or the app
4. **Use wikilinks** to connect related ideas

## Security

- Vault is in `Documents/` (standard Mac location)
- Can be backed up or synced with iCloud/cloud storage
- All notes are plain Markdown (no vendor lock-in)
- No sensitive data should be stored here (use 1Password for secrets)

## Backup

The vault is a regular folder:
```bash
# Backup
cp -r ~/Documents/Obsidian\ Vault ~/Documents/Obsidian\ Vault.backup

# Manual backup to external drive
cp -r ~/Documents/Obsidian\ Vault /Volumes/ExternalDrive/
```

## Next Steps

1. **Open Obsidian** and explore the vault
2. **Create daily notes** after each session
3. **Build out Research/** and **Daily/** folders
4. **Link notes together** with `[[wikilinks]]`
5. **Use graph view** to see knowledge connections

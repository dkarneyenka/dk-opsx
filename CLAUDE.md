# dk-opsx Plugin

## Purpose

OpenSpec integration for spec-driven development. Wraps the `openspec` CLI into the three-layer agent architecture for managing change lifecycle, artifact generation, spec syncing, and CLI wrapper generation from interface specs.

## Architecture

Three-layer execution model:
- **Layer 1** — CLI skills in `commands/` (atomic openspec operations)
- **Layer 2** — Worker agent `dk-opsx-worker` (scoped CLI access)
- **Layer 3** — Orchestrator agent `dk-opsx-orchestrator` (coordinates workflows)

## Usage

### Change lifecycle

```
/dk-opsx:new         Start a new change
/dk-opsx:continue    Create the next artifact
/dk-opsx:ff          Fast-forward: create all artifacts at once
/dk-opsx:propose     Create change with all artifacts
/dk-opsx:apply       Implement tasks from a change
/dk-opsx:verify      Verify implementation matches spec
/dk-opsx:archive     Archive a completed change
/dk-opsx:sync        Sync delta specs to main
```

### Exploration and status

```
/dk-opsx:explore     Think through ideas (read-only, no code)
/dk-opsx:status      Show artifact completion status
```

## Available skills

| Skill | Type | Purpose |
|---|---|---|
| `knowledge-openspec-domain` | Knowledge | OpenSpec terminology, artifact types, workflow patterns |
| `flow-spec-driven-workflow` | Action | Full spec-driven development cycle as specFlow |
| `flow-generate-cli-wrapper` | Action | Generate hardened CLI wrapper from interface.yaml |

## Naming convention

| Component | Pattern |
|---|---|
| CLI wrapper | `dk-opsx-cli` |
| Slash commands | `/dk-opsx:<action>` |
| Worker agent | `@dk-opsx:worker` |
| Orchestrator | `@dk-opsx:orchestrator` |

# dk-opsx

Claude Code plugin for OpenSpec — spec-driven development workflow.

## Install

1. Open Claude Code
2. Run `/plugin`
3. Select **Add marketplace**
4. Paste: `https://github.com/dkarneyenka/dk-marketplace.git`
5. Install `dk-opsx`

## Prerequisites

- [openspec CLI](https://github.com/openspec-dev/openspec) v1.2.0+
- Run `openspec init` in your project to initialize

## Commands

| Command | Description |
|---|---|
| `/dk-opsx:new` | Start a new change |
| `/dk-opsx:continue` | Create the next artifact in a change |
| `/dk-opsx:ff` | Fast-forward: create all artifacts at once |
| `/dk-opsx:propose` | Create change with all artifacts |
| `/dk-opsx:apply` | Implement tasks from a change |
| `/dk-opsx:verify` | Verify implementation matches spec |
| `/dk-opsx:archive` | Archive a completed change |
| `/dk-opsx:explore` | Think through ideas (read-only) |
| `/dk-opsx:sync` | Sync delta specs to main specs |
| `/dk-opsx:status` | Show artifact completion status |

## Workflow

```
explore → new → continue (repeat) → apply → verify → archive
                    or
          new → ff/propose → apply → verify → archive
```

## Architecture

```
dk-opsx/
├── .claude-plugin/plugin.json
├── interface.yaml              ← CLI interface spec (self-referencing)
├── bin/dk-opsx-cli             ← Hardened CLI wrapper
├── commands/                   ← 10 slash commands
├── agents/                     ← Worker + orchestrator
├── skills/                     ← Knowledge + flow skills
└── setup/
```

## Setup

The plugin runs `setup/setup.sh` on install. Requirements:
- `openspec` CLI in PATH (`npm install -g openspec`)

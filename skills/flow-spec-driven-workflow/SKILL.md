---
name: flow-spec-driven-workflow
type: action
description: >
  Full spec-driven development cycle — new change through
  artifact creation, implementation, verification, and archival
scope: shared
execution_mode: interactive
model: claude-sonnet-4-6
effort: high
license: "Personal / Unlicensed"
metadata:
  version: "1.0.0"
  last_updated: "2026-03-30"
  changelog: "1.0.0: Initial"
  author: "Dzmitry Karneyenka"
---

# Spec-Driven Workflow

Full change lifecycle from proposal through implementation and archival.

## Prerequisites

### Environment variables

| Variable | Required | Description |
|---|---|---|
| — | — | OpenSpec must be initialized in the project (`openspec init`) |

### Inputs

| Parameter | Required | Default | Description |
|---|---|---|---|
| `changeName` | Yes | — | Name for the change |
| `changeDescription` | Yes | — | Brief description of what the change accomplishes |
| `executionMode` | No | `interactive` | Set to `orchestrated` when spawned |

## Step 0: Guard — verify prerequisites

1. Verify openspec is initialized (check for `.openspec/` or `openspec.config.yaml`).
   If not → abort: "Run `dk-opsx-cli project init` first."

2. Check `changeName` and `changeDescription`:
   - `executionMode=interactive` → ask user
   - `executionMode=orchestrated` → abort if missing

## Step 1: Create change

```bash
dk-opsx-cli changes new "$changeName"
```

## Step 2: Create artifacts

For each artifact in dependency order (proposal → specs → design → tasks):

1. Get instructions:
```bash
dk-opsx-cli artifacts instructions <artifact-id> --change "$changeName" --json
```

2. Read dependency artifacts from `dependencies` field.

3. Create artifact:
   - Use `template` as structure
   - Apply `context` and `rules` as constraints (do NOT copy into artifact)
   - Write to `outputPath`

4. Pause after each artifact for user review (interactive) or continue (orchestrated).

## Step 3: Implement tasks

Read the tasks artifact. For each task:
1. Read relevant specs and design for context
2. Implement the change
3. Mark task as done

## Step 4: Verify

Check three dimensions:
- **Completeness** — all tasks done, all specs covered
- **Correctness** — implementation matches WHEN/THEN scenarios
- **Coherence** — design decisions followed

Report findings categorized as CRITICAL/WARNING/SUGGESTION.

## Step 5: Archive

1. Validate:
```bash
dk-opsx-cli changes validate --change "$changeName"
```

2. Archive:
```bash
dk-opsx-cli changes archive "$changeName"
```

## Rules

- Never copy `context` or `rules` from instructions into artifact content
- Always read dependency artifacts before creating a new artifact
- In interactive mode, pause after each artifact for review
- In orchestrated mode, create all artifacts without pausing
- Verification must pass before archiving

## Output

Archived change with:
- All artifacts created (proposal, specs, design, tasks)
- Implementation matching specs
- Verification report (clean or with accepted findings)

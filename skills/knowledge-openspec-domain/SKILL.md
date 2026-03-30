---
name: knowledge-openspec-domain
type: knowledge
description: >
  OpenSpec terminology, artifact types, workflow patterns,
  delta spec format, and verification dimensions
license: "Personal / Unlicensed"
metadata:
  version: "1.0.0"
  last_updated: "2026-03-30"
  changelog: "1.0.0: Initial"
  author: "Dzmitry Karneyenka"
---

# OpenSpec Domain

## Overview

OpenSpec is a spec-driven development system where changes to a project are proposed, specified, designed, and implemented through a structured artifact workflow. An AI agent creates and manages artifacts; the `openspec` CLI handles state management and schema validation.

## Workflow

```
explore → new → continue (repeat) → apply → verify → archive
                    or
          new → ff/propose → apply → verify → archive
```

| Stage | What happens |
|---|---|
| **explore** | Think through ideas, no code changes |
| **new** | Create scaffolded change directory |
| **continue** | Create one artifact at a time in dependency order |
| **ff** | Fast-forward: create all remaining artifacts at once |
| **propose** | New + ff combined: create change with all artifacts |
| **apply** | Implement tasks from the tasks artifact |
| **verify** | Check implementation against spec, design, tasks |
| **archive** | Move completed change to archive, update main specs |
| **sync** | Push delta specs to main specs without archiving |

## Artifact Types (spec-driven schema)

| Artifact | Purpose | Dependencies |
|---|---|---|
| **proposal** | Why this change, what it affects, impact assessment | None |
| **specs** | Requirements in WHEN/THEN/AND scenario format | proposal |
| **design** | Technical decisions, goals, tradeoffs | proposal, specs |
| **tasks** | Implementation checklist with checkboxes | proposal, specs, design |

## Artifact Instructions

The `openspec instructions <artifact-id>` command returns JSON with:

| Field | Purpose | Goes in artifact? |
|---|---|---|
| `context` | Project constraints for AI guidance | **NO** — constraint only |
| `rules` | Artifact-specific rules for AI | **NO** — constraint only |
| `template` | Structure to use for the artifact | Yes — as skeleton |
| `instruction` | Schema-specific guidance | No — guidance for AI |
| `outputPath` | Where to write the artifact | Used for file path |
| `dependencies` | Completed artifacts to read first | Read for context |

**CRITICAL:** `context` and `rules` are constraints for the AI writer, NOT content to include in artifacts.

## Delta Spec Format

Changes to specs are expressed as deltas:

```markdown
## ADDED Requirements
### Requirement: <Name>
<Description>
#### Scenario: <Scenario>
- **WHEN** <trigger>
- **THEN** <outcome>

## MODIFIED Requirements
### Requirement: <Existing>
#### Scenario: <New>
(Only new scenarios — existing ones preserved)

## REMOVED Requirements
### Requirement: <To Remove>

## RENAMED Requirements
- FROM: `### Requirement: Old Name`
- TO: `### Requirement: New Name`
```

## Verification Dimensions

| Dimension | Checks |
|---|---|
| **Completeness** | All tasks done, all spec requirements covered |
| **Correctness** | Requirements implemented as specified, scenarios handled |
| **Coherence** | Design decisions followed, patterns consistent |

Issue severity: CRITICAL (blocker), WARNING (partial), SUGGESTION (improvement).

## Spec Syncing

- Agent-driven (Claude reads and edits, not programmatic diff)
- Preserve existing content not mentioned in delta
- Partial updates allowed (add scenario without copying entire requirement)
- Idempotent (running sync twice = same result)

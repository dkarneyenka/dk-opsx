---
name: flow-generate-cli-wrapper
type: action
description: >
  Generate a hardened CLI wrapper (bash script) and slash
  commands from an interface.yaml specification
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

# Generate CLI Wrapper from Interface Spec

Read an `interface.yaml` file and generate a hardened CLI wrapper script and corresponding slash command files.

## Prerequisites

### Inputs

| Parameter | Required | Default | Description |
|---|---|---|---|
| `specPath` | Yes | `./interface.yaml` | Path to the interface spec |
| `outputDir` | No | `.` | Plugin root directory for output |
| `executionMode` | No | `interactive` | Set to `orchestrated` when spawned |

## Step 0: Guard

1. Verify `specPath` exists and is valid YAML.
2. Validate required fields: `name`, `version`, `binary`, `resources`.

## Step 1: Parse interface spec

Read `interface.yaml` and extract:
- `binary` — output script name
- `underlying_tool` — dependency to check
- `resources` — all resource groups and their operations
- `convenience` — composite operations (if any)

## Step 2: Generate CLI wrapper

Create `bin/<binary>` with:

### Header
- Shebang, description, set -euo pipefail
- Dependency check for `underlying_tool`
- `die()` and `require_positional()` helpers

### Per-operation functions

For each resource.operation, generate a function `cmd_<resource>_<operation>()`:

1. **Positional args**: `require_positional` for each required positional
2. **Flag parsing**: `while/case` loop for each flag in the spec
   - Type validation (string, integer, boolean, enum)
   - `--help` handler with usage from spec description
   - Unknown flag rejection via `*) die "Unknown flag"`
3. **Required flag validation**: `[[ -z "$var" ]] && die "--flag is required"`
4. **Command construction**: Build `cmd` array from `maps_to` + parsed args
5. **exec**: `exec "${cmd[@]}"`

For repeatable flags: use `local -a` array, add with `+=`.
For boolean flags: shift 1 (no value), set to `true`.
For enum flags: validate against allowed values.

### Convenience operations

For each convenience operation:
1. Parse flags
2. Apply `template` string interpolation for templated fields
3. Compose from referenced atomic operations

### Main router

Generate `case "$resource"` → `case "$operation"` routing and help text from spec descriptions.

## Step 3: Generate commands

For each resource.operation, create `commands/<operation>.md`:

```markdown
---
description: {operation.description}
argument-hint: {derived from positional + flags}
allowed-tools: ["Bash(<binary> <resource> <operation> *)"]
---

{Brief instruction referencing the hardened CLI.}
The CLI validates inputs. Run `<binary> <resource> <operation> --help` for flags.
```

Group commands by resource. Use short, descriptive names.

## Step 4: Verify

1. Count generated functions vs spec operations — must match
2. Check every required flag has validation
3. Check every operation has `--help` handler
4. Check router covers all resources and operations
5. Check generated commands have correct `allowed-tools`

Report any mismatches.

## Rules

- Generated wrapper must reject unknown flags for every operation
- Generated wrapper must validate all required flags before calling underlying tool
- Every operation must support `--help`
- Quoting must use `"$var"` for all user-provided values
- Boolean flags take no value argument (shift 1, not shift 2)
- Enum flags must validate against allowed values from spec

## Output

Generated files:
- `bin/<binary>` — executable bash wrapper
- `commands/<name>.md` — one per operation (or grouped by resource)

Summary: operation count, resource count, convenience operation count.

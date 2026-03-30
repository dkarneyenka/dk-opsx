---
description: Sync delta specs from a change to main specs using intelligent merge
argument-hint: [--change "<name>"]
allowed-tools: ["Bash(dk-opsx-cli changes *)", "Bash(dk-opsx-cli specs *)", "Read", "Write", "Edit", "Glob", "Grep", "AskUserQuestion"]
---

Sync delta specs from a change into the main specification files using agent-driven intelligent merge.

1. Select change (ask user if not specified):
```bash
dk-opsx-cli changes list --json
```

2. Read the change's delta spec files (specs/<capability>/spec.md).

3. Read the corresponding main spec files.

4. For each delta spec, apply changes to main:
   - **ADDED** requirements: Append to main spec
   - **MODIFIED** requirements: Update matching section, preserve unchanged scenarios
   - **REMOVED** requirements: Remove from main spec
   - **RENAMED** requirements: Update heading

5. Show the user each change as it's applied. Pause for confirmation on conflicts.

6. Merging is idempotent — running sync twice produces the same result.

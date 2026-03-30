---
description: Show artifact completion status for an OpenSpec change
argument-hint: [--change "<name>"]
allowed-tools: ["Bash(dk-opsx-cli changes *)"]
---

Display which artifacts are complete, in progress, or pending for a change.

1. Select change (ask user if not specified):
```bash
dk-opsx-cli changes list --json
```

2. Get status:
```bash
dk-opsx-cli changes status --change "<name>" --json
```

3. Present a clear summary of artifact completion. Suggest next steps based on what's incomplete.

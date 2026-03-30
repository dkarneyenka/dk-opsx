---
description: Fast-forward — create all remaining artifacts in a change at once
argument-hint: [--change "<name>"]
allowed-tools: ["Bash(dk-opsx-cli changes *)", "Bash(dk-opsx-cli artifacts *)", "Read", "Write", "AskUserQuestion"]
---

Create all incomplete artifacts in a change sequentially.

1. Select change (ask user if not specified):
```bash
dk-opsx-cli changes list --json
```

2. Get status to find all incomplete artifacts:
```bash
dk-opsx-cli changes status --change "<name>" --json
```

3. For each incomplete artifact in dependency order:
   a. Get instructions:
   ```bash
   dk-opsx-cli artifacts instructions <artifact-id> --change "<name>" --json
   ```
   b. Read dependency artifacts
   c. Create the artifact following template and instructions
   d. Write to `outputPath`

4. After all artifacts created, show summary of what was generated.

**CRITICAL:** `context` and `rules` from instructions are AI constraints — never copy them into artifacts.

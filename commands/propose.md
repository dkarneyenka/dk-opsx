---
description: Create a new change with all artifacts generated at once
argument-hint: "<change-name>"
allowed-tools: ["Bash(dk-opsx-cli changes *)", "Bash(dk-opsx-cli artifacts *)", "Read", "Write", "AskUserQuestion"]
---

Create a new change and immediately generate all artifacts. Combines `/dk-opsx:new` and `/dk-opsx:ff`.

1. Ask for change name and description if not provided.

2. Create the change:
```bash
dk-opsx-cli changes new "<change-name>"
```

3. Get status:
```bash
dk-opsx-cli changes status --change "<change-name>" --json
```

4. For each artifact in dependency order:
   a. Get instructions: `dk-opsx-cli artifacts instructions <id> --change "<name>" --json`
   b. Read dependencies
   c. Create artifact following template
   d. Write to `outputPath`

5. Show summary of the complete proposal.

**CRITICAL:** `context` and `rules` from instructions are AI constraints — never copy them into artifacts.

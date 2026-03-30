---
description: Implement tasks from an OpenSpec change — read tasks artifact and execute implementation
argument-hint: [--change "<name>"]
allowed-tools: ["Bash(dk-opsx-cli changes *)", "Bash(dk-opsx-cli artifacts *)", "Read", "Write", "Edit", "Glob", "Grep", "Bash(*)"]
---

Implement the tasks defined in a change's tasks artifact.

1. Select change (ask user if not specified):
```bash
dk-opsx-cli changes list --json
```

2. Get task instructions:
```bash
dk-opsx-cli artifacts instructions tasks --change "<name>" --json
```

3. Read the tasks artifact to get the implementation checklist.

4. Read all dependency artifacts (proposal, specs, design) for context.

5. Implement each task:
   - Follow the spec requirements exactly
   - Follow design decisions
   - Check off tasks as completed
   - Pause and ask the user if a task is ambiguous

6. After implementation, suggest running `/dk-opsx:verify` to check completeness.

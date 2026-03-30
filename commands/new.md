---
description: Start a new OpenSpec change — creates scaffolded change directory with artifact templates
argument-hint: "<change-name>"
allowed-tools: ["Bash(dk-opsx-cli changes *)", "Bash(dk-opsx-cli artifacts *)", "AskUserQuestion"]
---

Start a new OpenSpec change. Ask the user for the change name if not provided.

1. Create the change:
```bash
dk-opsx-cli changes new "<change-name>"
```

2. Check status to see which artifacts need to be created:
```bash
dk-opsx-cli changes status --change "<change-name>" --json
```

3. Get instructions for the first artifact (proposal):
```bash
dk-opsx-cli artifacts instructions proposal --change "<change-name>" --json
```

4. Show the user the artifact template from the instructions and stop. Do NOT create the artifact — let the user review first.

Tell the user: "Change created. Use `/dk-opsx:continue` to create artifacts one at a time, or `/dk-opsx:ff` to create all at once."

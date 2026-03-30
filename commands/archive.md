---
description: Archive a completed change and optionally sync specs to main
argument-hint: [--change "<name>"]
allowed-tools: ["Bash(dk-opsx-cli changes *)", "AskUserQuestion"]
---

Archive a completed change. Optionally sync delta specs to main specs first.

1. Select change (ask user if not specified):
```bash
dk-opsx-cli changes list --json
```

2. Ask: "Do you want to sync delta specs to main specs before archiving?"
   - If yes, suggest running `/dk-opsx:sync` first

3. Validate the change before archiving:
```bash
dk-opsx-cli changes validate --change "<name>"
```

4. If validation passes, archive:
```bash
dk-opsx-cli changes archive "<name>"
```

5. Confirm archival to the user.

---
description: Create the next artifact in an OpenSpec change (one at a time)
argument-hint: [--change "<name>"]
allowed-tools: ["Bash(dk-opsx-cli changes *)", "Bash(dk-opsx-cli artifacts *)", "Read", "Write", "AskUserQuestion"]
---

Create the next incomplete artifact in a change. Ask the user to select a change if not specified.

1. List changes and ask user to select if `--change` not provided:
```bash
dk-opsx-cli changes list --json
```

2. Check which artifacts are incomplete:
```bash
dk-opsx-cli changes status --change "<name>" --json
```

3. Pick the first incomplete artifact. Get its instructions:
```bash
dk-opsx-cli artifacts instructions <artifact-id> --change "<name>" --json
```

4. Read any dependency artifacts listed in the instructions.

5. Create the artifact following the template and instructions:
   - `context` and `rules` from instructions are constraints for you — do NOT copy them into the artifact
   - Write the artifact to the `outputPath` from instructions
   - Use the `template` as the structure

6. Verify the file was written, then stop. Show the user what was created and suggest next steps.

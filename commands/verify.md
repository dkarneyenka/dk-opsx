---
description: Verify implementation matches OpenSpec artifacts — check completeness, correctness, coherence
argument-hint: [--change "<name>"]
allowed-tools: ["Bash(dk-opsx-cli changes *)", "Bash(dk-opsx-cli artifacts *)", "Read", "Glob", "Grep"]
---

Verify that the implementation matches the change's spec, design, and tasks.

1. Select change (ask user if not specified):
```bash
dk-opsx-cli changes list --json
```

2. Read all artifacts (proposal, specs, design, tasks) for the change.

3. Check three dimensions:

**Completeness** — Are all tasks done? Are all spec requirements covered?
- Read tasks artifact, verify all checkboxes checked
- Cross-reference spec requirements with implementation

**Correctness** — Does the implementation match requirements?
- For each WHEN/THEN scenario in specs, verify the code handles it
- Check edge cases mentioned in design

**Coherence** — Are design decisions followed consistently?
- Verify patterns match design.md decisions
- Check for inconsistencies between components

4. Categorize findings:
- **CRITICAL** — Requirement not implemented or wrong
- **WARNING** — Partial implementation or inconsistency
- **SUGGESTION** — Improvement opportunity

5. Present verification report. If all clear, suggest `/dk-opsx:archive`.

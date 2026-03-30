---
description: Think through ideas or problems without creating code — read-only exploration mode
argument-hint: "<topic>"
allowed-tools: ["Read", "Glob", "Grep", "Bash(dk-opsx-cli specs *)", "Bash(dk-opsx-cli schemas *)", "AskUserQuestion"]
---

Explore an idea, problem, or design question. This is read-only — no code changes, no artifacts.

1. Ask the user what they want to explore if not specified.

2. Gather context:
   - Read relevant specs: `dk-opsx-cli specs list --json`
   - Read relevant source files
   - Check existing changes for related work

3. Think through the problem:
   - Consider multiple approaches
   - Identify tradeoffs
   - Reference existing specs and patterns

4. Present findings to the user. Do NOT create files or make changes.

5. If the user wants to proceed, suggest: "Ready to start? Use `/dk-opsx:new` to create a change."

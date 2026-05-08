---
name: obsidian-daily
description: "Create or open today's daily note in the Obsidian vault. Use this skill when the user says 'daily note', 'today', 'start my day', 'what's on today', 'create daily', or any variation about starting their work day or checking today's plan. Also use when the user asks about pending tasks or today's schedule."
---

# Daily Note — Obsidian Second Brain

Create or open today's daily note using the Obsidian MCP.

## Steps

1. Use the Obsidian MCP to check if today's daily note exists in `Calendar/` with format `YYYY-MM-DD.md`
2. If it exists, read it and show a summary of tasks and notes
3. If it doesn't exist, create it with this structure:

```markdown
---
type: daily
date: {today YYYY-MM-DD}
tags: [daily]
---

# {Day of week}, {Month} {Day}, {Year}

## Plan for today
-

## Notes
-

## Tasks
- [ ]

## End of day
-
```

4. Save it to `Calendar/{YYYY-MM-DD}.md`
5. Search for meetings scheduled today (check `01-Projects/*/meetings/` for today's date in filenames)
6. Search for pending tasks from previous daily notes that are not completed (`- [ ]`)
7. Show a summary: today's plan, scheduled meetings, and carried-over tasks

## Vault Structure Reference

```
Calendar/          → Daily notes (YYYY-MM-DD.md)
01-Projects/       → Active projects with meetings/, tickets/, etc.
00-Inbox/          → Unprocessed captures
```

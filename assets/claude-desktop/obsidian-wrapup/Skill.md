---
name: obsidian-wrapup
description: "Generate an end-of-day summary and prepare for tomorrow in the Obsidian vault. Use this skill when the user says 'wrap up', 'end of day', 'close the day', 'what did I do today', 'daily summary', 'EOD', or wants to review what happened during the day and carry forward pending tasks."
---

# End of Day Wrapup — Obsidian Second Brain

Generate an end-of-day summary using the Obsidian MCP.

## Steps

1. Find today's daily note in `Calendar/` (format: `YYYY-MM-DD.md`)
2. Search all projects for today's activity:
   - Meetings created today (files with today's date in `*/meetings/`)
   - Tickets created or updated today
   - Decisions recorded today
   - Notes captured today (in `00-Inbox/`)
3. Collect all tasks completed today (`- [x]`)
4. Collect all tasks still pending (`- [ ]`)
5. Update today's daily note by appending an "End of day" section:

```markdown
## End of Day Summary

### Completed
- {list of completed tasks and activities}

### Still Pending
- {list of pending tasks, carried forward}

### Key Notes
- {any important observations from the day}

### Tomorrow
- [ ] {carry-forward tasks}
```

6. If there are unprocessed inbox items, remind the user
7. Show the complete summary to the user

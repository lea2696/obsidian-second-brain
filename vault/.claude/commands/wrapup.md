# Skill: End of Day Wrapup

Generate an end-of-day summary and prepare for tomorrow.

## Steps

1. Find today's daily note in `Calendar/`
2. Scan all projects for today's activity:
   - Meetings created today
   - Tickets created or updated today
   - Decisions recorded today
   - Notes captured today
3. Collect all tasks completed today (`- [x]` with today's date)
4. Collect all tasks still pending (`- [ ]`)
5. Update today's daily note with an "End of day" section:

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

6. If there are inbox items, remind to process them
7. Show the summary to the user

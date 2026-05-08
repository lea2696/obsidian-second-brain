# Skill: Daily Note

Create or open today's daily note.

## Steps

1. Check if today's daily note already exists in `Calendar/` with format `YYYY-MM-DD.md`
2. If it exists, read it and show a summary of tasks and notes
3. If it doesn't exist, create it using this structure:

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
5. Show what meetings are scheduled (check `01-Projects/*/meetings/` for today's date)
6. Show pending tasks from previous dailys that are not completed

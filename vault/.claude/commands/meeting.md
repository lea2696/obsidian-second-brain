# Skill: Meeting Notes

Create a new meeting note for a project.

## Steps

1. Ask which project (list available projects from `01-Projects/` folders)
2. Ask for the meeting topic/title
3. Ask for attendees (suggest team members if known)
4. Create the meeting note with this structure:

```markdown
---
type: meeting
date: {today YYYY-MM-DD}
project: {project}
attendees: [{attendees}]
tags: [meeting, {project}]
---

# {Topic}

**Date:** {YYYY-MM-DD HH:mm}
**Project:** {project}
**Attendees:** {attendees}

## Agenda
-

## Notes


## Action Items
- [ ]

## Decisions Made
-

## Follow-ups
- [ ]
```

5. Save to `01-Projects/{project}/meetings/{YYYY-MM-DD}-{topic-slug}.md`
6. If Granola MCP is available, ask if they want to import a recent meeting transcript

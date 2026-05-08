---
name: obsidian-meeting
description: "Create meeting notes in the Obsidian vault. Use this skill when the user mentions meetings, calls, syncs, standups, retros, reviews, or any kind of group discussion they want to document. Also use when the user asks to take notes for a meeting, document a call, or create meeting minutes."
---

# Meeting Notes — Obsidian Second Brain

Create a new meeting note for a project using the Obsidian MCP.

## Steps

1. Ask which project — use the Obsidian MCP to list folders in `01-Projects/` and present them as options
2. Ask for the meeting topic/title
3. Ask for attendees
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
6. If the Granola MCP is available, ask if they want to import a recent meeting transcript

## File Naming

- Slug: lowercase, hyphens instead of spaces, no special characters
- Example: `2024-12-20-sprint-review.md`

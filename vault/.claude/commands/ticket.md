# Skill: Create Ticket

Create a new ticket/task for a project.

## Steps

1. Ask which project (list available projects from `01-Projects/` folders)
2. Ask for the ticket title
3. Ask for priority (high, medium, low) — default: medium
4. Ask for a description
5. Create the ticket with this structure:

```markdown
---
type: ticket
date: {today YYYY-MM-DD}
project: {project}
status: open
priority: {priority}
tags: [ticket, {project}]
---

# {Title}

**Project:** {project}
**Created:** {YYYY-MM-DD}
**Status:** open
**Priority:** {priority}

## Description
{description}

## Acceptance Criteria
- [ ]

## Technical Notes


## Related
-

## Progress Log
### {YYYY-MM-DD}
- Created ticket
```

6. Save to `01-Projects/{project}/tickets/TICKET-{slug}.md`

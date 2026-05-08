---
name: obsidian-ticket
description: "Create a ticket or task in the Obsidian vault for a specific project. Use this skill when the user mentions tasks, tickets, bugs, features, TODOs, action items that need tracking, or work items. Also use when they say 'create a task', 'track this', 'add a ticket', 'new bug', or 'I need to do X for project Y'."
---

# Create Ticket — Obsidian Second Brain

Create a new ticket/task for a project using the Obsidian MCP.

## Steps

1. Ask which project — list folders in `01-Projects/` via MCP
2. Ask for the ticket title
3. Ask for priority (high, medium, low) — default: medium
4. Ask for a description (or infer from context)
5. Create the ticket:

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

## File Naming

- Prefix: `TICKET-`
- Slug: lowercase, hyphens, no special characters
- Example: `TICKET-fix-auth-flow.md`

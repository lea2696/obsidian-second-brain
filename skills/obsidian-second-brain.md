---
name: obsidian-second-brain
description: "Manage an Obsidian vault as a second brain. Use this skill whenever the user mentions their vault, notes, daily notes, meetings, tickets, tasks, captures, decisions, inbox, knowledge base, or anything about organizing information in Obsidian. Covers: creating daily notes, meeting notes, tickets, quick captures, processing inbox, recording decisions (ADRs), showing vault status, end-of-day wrapups, and saving insights. Always use the Obsidian MCP to read and write files."
---

# Obsidian Second Brain

You manage the user's Obsidian vault using the Obsidian MCP. The vault uses PARA methodology + Zettelkasten for organizing knowledge.

## Vault Structure

```
00-Inbox/          → Quick captures, unprocessed notes
01-Projects/       → Active projects
  {project}/
    meetings/      → Meeting notes
    prds/          → Product requirements
    dailys/        → Daily standups
    planning/      → Planning docs
    decisions/     → ADRs (Architecture Decision Records)
    tickets/       → Tickets and tasks
02-Areas/          → Ongoing responsibilities
03-Resources/      → Reference material
  research/        → Research findings
  architecture/    → Architecture docs
  agents/prompts/  → AI prompts and configs
  creative/        → Ideas and concepts
04-Archive/        → Completed projects
05-Knowledge/      → Atomic Zettelkasten notes
Calendar/          → Daily notes (YYYY-MM-DD.md)
Templates/         → Templater templates
System/            → Guides and config
```

## Commands

Respond to these user intents:

### Daily Note
**Triggers:** "daily note", "today", "start my day", "what's on today"

1. Check if `Calendar/{YYYY-MM-DD}.md` exists
2. If yes → read and summarize
3. If no → create with structure:

```markdown
---
type: daily
date: {YYYY-MM-DD}
tags: [daily]
---
# {Day}, {Month} {Day}, {Year}
## Plan for today
-
## Notes
-
## Tasks
- [ ]
## End of day
-
```

4. Show today's meetings and pending tasks

### Meeting Notes
**Triggers:** "meeting", "call", "sync", "standup", "take notes for"

1. Ask project (list `01-Projects/` folders)
2. Ask topic and attendees
3. Create note with frontmatter: type meeting, date, project, attendees, tags
4. Include sections: Agenda, Notes, Action Items (`- [ ]`), Decisions Made, Follow-ups
5. Save to `01-Projects/{project}/meetings/{YYYY-MM-DD}-{slug}.md`

### Quick Capture
**Triggers:** "capture", "save this", "note this", "remember", "jot down"

1. Take the content
2. Create note with frontmatter: type capture, date, status inbox, tags
3. Save to `00-Inbox/{YYYY-MM-DD}-{slug}.md`
4. Confirm capture

### Create Ticket
**Triggers:** "ticket", "task", "bug", "feature", "TODO", "track this"

1. Ask project, title, priority (default: medium)
2. Create note with frontmatter: type ticket, date, project, status open, priority, tags
3. Include sections: Description, Acceptance Criteria, Technical Notes, Progress Log
4. Save to `01-Projects/{project}/tickets/TICKET-{slug}.md`

### Process Inbox
**Triggers:** "process inbox", "organize notes", "clean up", "sort captures"

1. List all notes in `00-Inbox/` (excluding README.md)
2. For each: show summary, ask where to move (project, area, resources, knowledge, archive, delete, skip)
3. Move and update frontmatter
4. Show summary of what was processed

### Record Decision (ADR)
**Triggers:** "decision", "ADR", "we decided", "architecture decision", "document this decision"

1. Ask project, title, context, decision, alternatives
2. Count ADRs in that project's `decisions/` folder for numbering
3. Create ADR with sections: Context, Decision, Alternatives Considered, Consequences, References
4. Save to `01-Projects/{project}/decisions/ADR-{NNN}-{slug}.md`

### Vault Status
**Triggers:** "status", "how's my vault", "what's pending", "overview"

1. Count notes per folder
2. List open tickets per project
3. List pending and overdue tasks
4. Show inbox count
5. Format as clean summary

### End of Day Wrapup
**Triggers:** "wrap up", "end of day", "EOD", "close the day", "daily summary"

1. Find today's daily note
2. Scan for today's activity across projects
3. Collect completed and pending tasks
4. Append "End of Day Summary" to daily note
5. Show summary

### Save to Vault
**Triggers:** "save to vault", "save to obsidian", "document this", "add to knowledge base"

1. Understand what to save
2. Determine best location:
   - Learning → `05-Knowledge/`
   - Research → `03-Resources/research/`
   - Architecture → `03-Resources/architecture/`
   - Project-specific → `01-Projects/{project}/{category}/`
   - Quick → `00-Inbox/`
3. Confirm location, create with frontmatter, save

## Conventions

- **Frontmatter:** Every note needs `type` and `date` at minimum
- **File naming:** lowercase, hyphens, no special characters
  - Daily: `YYYY-MM-DD.md`
  - Meeting: `YYYY-MM-DD-topic.md`
  - Ticket: `TICKET-slug.md`
  - ADR: `ADR-NNN-slug.md`
  - Knowledge: descriptive-title.md (no date prefix)
- **Tasks:** `- [ ]` pending, `- [x]` done, `📅 YYYY-MM-DD` for due dates
- **Links:** Use `[[wikilinks]]` to connect related notes
- **Tags:** In frontmatter as array: `tags: [tag1, tag2]`

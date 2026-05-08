---
name: obsidian-inbox
description: "Process and organize notes in the Obsidian vault inbox. Use this skill when the user says 'process inbox', 'organize my notes', 'clean up inbox', 'sort my captures', or asks about unprocessed notes. This skill helps triage captured notes into the correct vault location."
---

# Process Inbox — Obsidian Second Brain

Review and organize notes in the inbox using the Obsidian MCP.

## Steps

1. List all notes in `00-Inbox/` (excluding README.md) via MCP
2. If empty, tell the user the inbox is clean
3. For each note, read it and show a summary, then ask what to do:
   - **Move to project**: Ask which project and category (meetings, tickets, prds, planning, decisions) → move to `01-Projects/{project}/{category}/`
   - **Move to area**: Ask which area → move to `02-Areas/{area}/`
   - **Move to resources**: Ask which category → move to `03-Resources/{category}/`
   - **Move to knowledge**: Rework as atomic Zettelkasten note → move to `05-Knowledge/`
   - **Archive**: Move to `04-Archive/`
   - **Delete**: Remove the note
   - **Skip**: Leave in inbox for later
4. When moving, update the note's frontmatter: change `status` from `inbox` to the appropriate value
5. After processing, show a summary:
   - How many notes processed
   - Where they were moved
   - How many remain in inbox

## Vault Structure

```
00-Inbox/          → Notes to process (source)
01-Projects/       → Active projects
02-Areas/          → Ongoing responsibilities
03-Resources/      → Reference material
04-Archive/        → Completed/old stuff
05-Knowledge/      → Atomic Zettelkasten notes
```

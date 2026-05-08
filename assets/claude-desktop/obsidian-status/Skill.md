---
name: obsidian-status
description: "Show the current status of the Obsidian vault and active projects. Use this skill when the user asks 'how's my vault', 'what's pending', 'show status', 'project overview', 'what's open', or asks about their tasks, inbox, or project state."
---

# Vault Status — Obsidian Second Brain

Show the current status of the vault using the Obsidian MCP.

## Steps

1. Count notes by folder using MCP:
   - `00-Inbox/` — pending notes to process
   - `01-Projects/` — active projects and their contents
   - `02-Areas/` — active areas
   - `05-Knowledge/` — knowledge base size

2. For each project in `01-Projects/`:
   - Count meetings, tickets, decisions, PRDs
   - List open tickets (frontmatter `status: open`)
   - Note recent activity (files from last 7 days)

3. Search for pending tasks across the vault:
   - Tasks with `- [ ]` that are not completed
   - Group by project
   - Highlight overdue tasks (past due date with 📅)

4. Show inbox status:
   - Number of unprocessed notes
   - Oldest note date

5. Format as a clean summary:
```
📊 Vault Status
═══════════════
📥 Inbox: {n} notes pending
📁 Projects: {n} active
📝 Knowledge base: {n} notes
✅ Tasks: {done}/{total} completed

Project breakdown:
  {project1}: {n} meetings, {n} tickets ({n} open), {n} decisions
  {project2}: ...

⚠️ Overdue tasks:
  - [ ] {task} 📅 {date} ({project})
```

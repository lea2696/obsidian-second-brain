# Skill: Vault Status

Show the current status of the vault and active projects.

## Steps

1. Count notes by folder:
   - `00-Inbox/` — pending notes to process
   - `01-Projects/` — active projects and their contents
   - `02-Areas/` — active areas
   - `05-Knowledge/` — knowledge base size

2. For each project in `01-Projects/`:
   - Count meetings, tickets, decisions, PRDs
   - Show open tickets (status: open in frontmatter)
   - Show recent activity (files modified in last 7 days)

3. Show pending tasks across the vault:
   - Tasks with `- [ ]` that are not completed
   - Group by project
   - Highlight overdue tasks (past due date)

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

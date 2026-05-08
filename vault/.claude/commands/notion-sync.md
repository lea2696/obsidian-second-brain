# Skill: Notion Sync

Sync a note or project information with Notion.

## Prerequisites
- Notion MCP must be configured (connected via Claude.ai or Claude Desktop)

## Steps

1. Ask what to sync:
   - **A specific note**: ask which note or provide a path
   - **Project overview**: sync a project's status and key info
   - **Meeting notes**: sync recent meeting notes

2. If syncing a specific note:
   - Read the note content
   - Ask for the Notion page URL or page ID to sync to
   - If no page ID provided, ask if they want to create a new Notion page
   - Format the content for Notion (convert wikilinks to plain text, format tasks)
   - Use Notion MCP to create or update the page

3. If syncing a project overview:
   - Read the project's `_overview.md`
   - Gather stats: open tickets, recent meetings, pending decisions
   - Format as a Notion page with databases for tickets
   - Create or update in Notion

4. If syncing meeting notes:
   - List recent meetings for the selected project
   - Let user pick which ones to sync
   - Create Notion pages for each meeting

5. Confirm what was synced and provide Notion links if available

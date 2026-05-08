# Skill: Process Inbox

Review and organize notes in the inbox.

## Steps

1. List all notes in `00-Inbox/` (excluding README.md)
2. For each note, show a summary and ask what to do:
   - **Move to project**: Move to `01-Projects/{project}/{category}/` — ask which project and category
   - **Move to area**: Move to `02-Areas/` — ask which area
   - **Move to resources**: Move to `03-Resources/{category}/`
   - **Move to knowledge**: Move to `05-Knowledge/` as a Zettelkasten note
   - **Archive**: Move to `04-Archive/`
   - **Delete**: Remove the note
   - **Skip**: Leave in inbox for later
3. Update the note's frontmatter `status` from `inbox` to the appropriate value
4. After processing all notes, show a summary:
   - How many notes processed
   - Where they were moved
   - How many remain in inbox

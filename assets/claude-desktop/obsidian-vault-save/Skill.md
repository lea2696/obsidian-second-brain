---
name: obsidian-vault-save
description: "Save notes, insights, learnings, or information to the Obsidian vault. Use this skill whenever the user wants to save something to their vault, document a finding, store a code insight, save research, or preserve any piece of information. Also use when the user says 'save this to obsidian', 'note this in my vault', 'document this', 'save for later', or 'add to my knowledge base'."
---

# Save to Obsidian Vault

Save a note, insight, or piece of information to the Obsidian vault using the Obsidian MCP.

## Steps

1. Understand what the user wants to save (from conversation context or ask)
2. Determine the best location in the vault:
   - **Code insight / learning** → `05-Knowledge/` (atomic note, descriptive title)
   - **Research finding** → `03-Resources/research/`
   - **Architecture note** → `03-Resources/architecture/`
   - **Meeting note** → `01-Projects/{project}/meetings/` (ask project)
   - **Decision** → `01-Projects/{project}/decisions/` (ask project)
   - **Quick capture** → `00-Inbox/`
   - **Prompt / agent config** → `03-Resources/agents/prompts/`
3. Suggest the best location and ask the user to confirm
4. Create the note with proper frontmatter:

```markdown
---
type: {knowledge | research | architecture | capture | meeting | decision}
date: {today YYYY-MM-DD}
project: {project if applicable}
source: {where this information came from}
tags: [{relevant tags}]
---

# {Clear Descriptive Title}

{Content written clearly}

## References
- {source links if applicable}

## Connected Notes
- [[related-note]] — why it connects
```

5. Write the file via MCP
6. Confirm to the user with the file path

## Naming Conventions

- Knowledge notes: descriptive title, no date prefix (e.g., `redis-caching-patterns.md`)
- Dated notes: `YYYY-MM-DD-topic-slug.md`
- Always lowercase, hyphens instead of spaces, no special characters

## Vault Structure

```
00-Inbox/          → Quick captures
01-Projects/       → Project-specific notes
03-Resources/      → Reference material, research, architecture
05-Knowledge/      → Atomic Zettelkasten notes (one idea per note)
```

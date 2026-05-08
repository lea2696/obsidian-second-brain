# Skill: Save to Obsidian Vault

Save a note, insight, or piece of information to the Obsidian vault from any project.

## Usage
User says: `/vault-save` or "save this to my vault" or "save to obsidian"

## Vault Location
{{VAULT_PATH}}

## Steps

1. Ask what the user wants to save (or use the context from the conversation)
2. Determine the best location in the vault:
   - **Code insight / learning** → `05-Knowledge/`
   - **Research finding** → `03-Resources/research/`
   - **Architecture note** → `03-Resources/architecture/`
   - **Meeting note** → `01-Projects/{project}/meetings/`
   - **Decision** → `01-Projects/{project}/decisions/`
   - **Quick capture** → `00-Inbox/`
   - **Prompt / agent config** → `03-Resources/agents/prompts/`
3. Ask the user to confirm the location (suggest the best one)
4. Create the note with proper frontmatter:

```markdown
---
type: {appropriate type}
date: {today YYYY-MM-DD}
project: {project if applicable}
source: {current repo/project name}
tags: [{relevant tags}]
---

# {Title}

{Content}

---
*Saved from {source} on {date}*
```

5. Write the file to the vault using the file system (the vault is just a folder on disk)
6. Confirm to the user with the file path

## Important
- The vault is a local folder at the path above — just write files directly
- Always include frontmatter with `type` and `date`
- Use the naming conventions from the vault (YYYY-MM-DD prefix for dated notes)
- Connect to existing notes with `[[wikilinks]]` when relevant

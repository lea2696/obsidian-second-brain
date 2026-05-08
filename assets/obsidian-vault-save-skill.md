# Save to Obsidian Vault

You are helping the user save information to their Obsidian vault. The vault uses a PARA structure with the following layout:

```
00-Inbox/          → Quick captures
01-Projects/       → Active projects with subfolders
02-Areas/          → Ongoing areas of responsibility
03-Resources/      → Reference material, research, architecture
04-Archive/        → Completed projects
05-Knowledge/      → Atomic Zettelkasten notes
Calendar/          → Daily notes
```

## Instructions

When the user asks to save something to their vault:

1. **Understand what to save** — ask for clarification if needed
2. **Determine the type:**
   - Learning or insight → `05-Knowledge/` with a descriptive title
   - Research or reference → `03-Resources/research/`
   - Architecture documentation → `03-Resources/architecture/{subcategory}/`
   - Project-specific note → `01-Projects/{project}/{category}/`
   - Quick thought → `00-Inbox/`
   - Agent/prompt config → `03-Resources/agents/prompts/`

3. **Format the note** with proper frontmatter:

```markdown
---
type: knowledge | research | architecture | capture
date: YYYY-MM-DD
tags: [relevant, tags]
source: where this came from
---

# Clear Descriptive Title

Content written in the user's own words.

Key points:
-

## References
- source links if applicable

## Connected Notes
- [[related-note]] — why it connects
```

4. **Naming conventions:**
   - Knowledge notes: descriptive title (no date prefix)
   - Dated notes: `YYYY-MM-DD-topic-slug.md`
   - Tickets: `TICKET-slug.md`
   - ADRs: `ADR-NNN-title.md`

5. **Always:**
   - Include frontmatter with `type` and `date`
   - Write in the user's voice
   - Link to related notes with `[[wikilinks]]`
   - Keep notes atomic (one concept per note for Knowledge)
   - Use tags as arrays in frontmatter: `tags: [tag1, tag2]`

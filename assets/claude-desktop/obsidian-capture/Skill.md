---
name: obsidian-capture
description: "Capture a quick note to the Obsidian vault inbox. Use this skill when the user wants to save a quick thought, idea, snippet, learning, or anything they don't want to forget. Also use when they say 'save this', 'note this down', 'capture', 'remember this', or 'jot this down'. The note goes to the inbox for later processing."
---

# Quick Capture — Obsidian Second Brain

Capture a quick note to the inbox using the Obsidian MCP.

## Steps

1. Take what the user wants to capture (from context or ask)
2. Ask for optional tags (or infer from content)
3. Create a note with this structure:

```markdown
---
type: capture
date: {today YYYY-MM-DD}
captured_at: {YYYY-MM-DD HH:mm}
status: inbox
tags: [inbox, {optional tags}]
---

# {Auto-generated title from content}

{Content}

---
*Captured on {YYYY-MM-DD} at {HH:mm}*
```

4. Save to `00-Inbox/{YYYY-MM-DD}-{slug}.md`
5. Confirm the capture and mention they can process inbox items later

## Important

- Keep the title concise and descriptive
- Don't over-organize — the inbox is for quick dumps
- Slug: lowercase, hyphens, no special characters

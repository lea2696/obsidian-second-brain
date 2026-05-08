# Skill: Quick Capture

Capture a quick note to the inbox for later processing.

## Steps

1. Ask what the user wants to capture (or use the text they already provided)
2. Ask for optional tags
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
*Captured on {YYYY-MM-DD} at {HH:mm} — process with /inbox*
```

4. Save to `00-Inbox/{YYYY-MM-DD}-{slug}.md`
5. Confirm capture and remind about `/inbox` to process later

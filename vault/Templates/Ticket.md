---
type: ticket
date: <% tp.date.now("YYYY-MM-DD") %>
project: <% await tp.system.suggester(app.vault.getAbstractFileByPath("01-Projects").children.filter(f => f.children).map(f => f.name), app.vault.getAbstractFileByPath("01-Projects").children.filter(f => f.children).map(f => f.name), false, "Select project") %>
status: open
priority: medium
tags: [ticket]
---

<%*
const project = tp.frontmatter.project;
const title = await tp.system.prompt("Ticket title");
const slug = title.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
const fileName = "TICKET-" + slug;
await tp.file.rename(fileName);
await tp.file.move("01-Projects/" + project + "/tickets/" + fileName);
-%>

# <% title %>

**Project:** <% project %>
**Created:** <% tp.date.now("YYYY-MM-DD") %>
**Status:** open
**Priority:** medium

## Description


## Acceptance Criteria
- [ ] 

## Technical Notes


## Related
- 

## Progress Log
### <% tp.date.now("YYYY-MM-DD") %>
- Created ticket

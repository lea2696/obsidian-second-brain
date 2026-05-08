---
type: meeting
date: <% tp.date.now("YYYY-MM-DD") %>
project: <% await tp.system.suggester(app.vault.getAbstractFileByPath("01-Projects").children.filter(f => f.children).map(f => f.name), app.vault.getAbstractFileByPath("01-Projects").children.filter(f => f.children).map(f => f.name), false, "Select project") %>
tags: [meeting]
---

<%*
const project = tp.frontmatter.project;
const topic = await tp.system.prompt("Meeting topic");
const fileName = tp.date.now("YYYY-MM-DD") + "-" + topic.toLowerCase().replace(/\s+/g, "-");
await tp.file.rename(fileName);
await tp.file.move("01-Projects/" + project + "/meetings/" + fileName);
-%>

# <% topic %>

**Date:** <% tp.date.now("YYYY-MM-DD HH:mm") %>
**Project:** <% project %>

## Attendees
<%*
const teamMembers = [{{TEAM_MEMBERS}}];
for (const member of teamMembers) {
  tR += "- " + member + "\n";
}
-%>

## Agenda
- 

## Notes


## Action Items
- [ ] 

## Decisions Made
- 

## Follow-ups
- [ ] 

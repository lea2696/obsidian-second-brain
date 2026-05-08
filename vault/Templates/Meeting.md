---
type: meeting
date: <% tp.date.now("YYYY-MM-DD") %>
project: <% await tp.system.suggester(app.vault.getAbstractFileByPath("01-Projects").children.filter(f => f.children).map(f => f.name), app.vault.getAbstractFileByPath("01-Projects").children.filter(f => f.children).map(f => f.name), false, "Select project") %>
tags: [meeting]
---

<%*
const project = tp.frontmatter.project;
const topic = await tp.system.prompt("Meeting topic");
const slug = topic.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
const fileName = tp.date.now("YYYY-MM-DD") + "-" + slug;
await tp.file.rename(fileName);
await tp.file.move("01-Projects/" + project + "/meetings/" + fileName);
-%>

# <% topic %>

**Date:** <% tp.date.now("YYYY-MM-DD HH:mm") %>
**Project:** <% project %>

## Attendees
<%*
// Team members — setup.sh populates this array via managed block.
// If empty, the section renders without names (add them manually).
/* eslint-disable */
<!-- BEGIN MANAGED TEAM_MEMBERS -->
const teamMembers = [];
<!-- END MANAGED TEAM_MEMBERS -->
/* eslint-enable */
if (teamMembers.length > 0) {
  for (const member of teamMembers) {
    tR += "- " + member + "\n";
  }
} else {
  tR += "- \n";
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

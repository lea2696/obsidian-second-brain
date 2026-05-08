---
type: daily
date: <% tp.date.now("YYYY-MM-DD") %>
tags: [daily, standup]
---

<%*
const fileName = tp.date.now("YYYY-MM-DD");
await tp.file.rename(fileName);
-%>

# Standup — <% tp.date.now("dddd, MMMM D, YYYY") %>

## Yesterday
- 

## Today
- 

## Blockers
- 

## Team Updates
<%*
const teamMembers = [{{TEAM_MEMBERS}}];
for (const member of teamMembers) {
  tR += "### " + member + "\n- \n\n";
}
-%>

## Notes
- 

---
*Tasks due today:*
```dataview
TASK
WHERE !completed AND due = date(today)
SORT priority DESC
```

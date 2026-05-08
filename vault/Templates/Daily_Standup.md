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
// Team members — setup.sh populates this array via managed block.
// If empty, the section renders a single placeholder entry.
/* eslint-disable */
<!-- BEGIN MANAGED TEAM_MEMBERS -->
const teamMembers = [];
<!-- END MANAGED TEAM_MEMBERS -->
/* eslint-enable */
if (teamMembers.length > 0) {
  for (const member of teamMembers) {
    tR += "### " + member + "\n- \n\n";
  }
} else {
  tR += "### (add team members)\n- \n\n";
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

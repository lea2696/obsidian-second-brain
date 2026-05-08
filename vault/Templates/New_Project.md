---
type: project
date: <% tp.date.now("YYYY-MM-DD") %>
status: active
tags: [project]
---

<%*
const projectName = await tp.system.prompt("Project name (slug, e.g. my-project)");
const description = await tp.system.prompt("Short project description");

// Validate project name
if (!projectName || !/^[a-zA-Z0-9_-]+$/.test(projectName)) {
  new Notice("Invalid project name. Use only letters, numbers, hyphens, and underscores.");
  return;
}

const basePath = "01-Projects/" + projectName;
const subdirs = ["meetings", "prds", "dailys", "planning", "decisions", "tickets"];

// Create directory structure
for (const dir of subdirs) {
  const dirPath = basePath + "/" + dir;
  const readmePath = dirPath + "/README.md";
  if (!app.vault.getAbstractFileByPath(dirPath)) {
    await app.vault.createFolder(dirPath);
    await app.vault.create(readmePath, "# " + projectName + " — " + dir + "\n");
  }
}

// Rename and move the overview file
const fileName = "_overview";
await tp.file.rename(fileName);
await tp.file.move(basePath + "/" + fileName);
-%>

# <% projectName %>

## Description
<% description %>

## Links
- PRD:
- Repo:
- Staging:
- Production:

## Team
- 

## Status
- **Created:** <% tp.date.now("YYYY-MM-DD") %>
- **Status:** Active

## Key Decisions
<!-- Link ADRs here as they are created -->

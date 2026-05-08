---
type: decision
date: <% tp.date.now("YYYY-MM-DD") %>
project: <% await tp.system.suggester(app.vault.getAbstractFileByPath("01-Projects").children.filter(f => f.children).map(f => f.name), app.vault.getAbstractFileByPath("01-Projects").children.filter(f => f.children).map(f => f.name), false, "Select project") %>
status: proposed
tags: [adr, decision]
---

<%*
const project = tp.frontmatter.project;
const title = await tp.system.prompt("Decision title");

// Count existing ADRs in this project only (not globally)
const projectDecisionsPath = "01-Projects/" + project + "/decisions";
const allFiles = app.vault.getFiles();
const projectADRs = allFiles.filter(f => f.path.startsWith(projectDecisionsPath + "/") && f.name.startsWith("ADR-"));
const num = String(projectADRs.length + 1).padStart(3, "0");

const slug = title.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
const fileName = "ADR-" + num + "-" + slug;
await tp.file.rename(fileName);
await tp.file.move("01-Projects/" + project + "/decisions/" + fileName);
-%>

# ADR: <% title %>

**Status:** Proposed
**Date:** <% tp.date.now("YYYY-MM-DD") %>
**Project:** <% project %>
**Decision makers:**

## Context
What is the issue that we're seeing that motivates this decision?

## Decision
What is the change that we're proposing and/or doing?

## Alternatives Considered

### Option A
- Pros:
- Cons:

### Option B
- Pros:
- Cons:

## Consequences
What becomes easier or more difficult because of this change?

### Positive
- 

### Negative
- 

### Risks
- 

## References
- 

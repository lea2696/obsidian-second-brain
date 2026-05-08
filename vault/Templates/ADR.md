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

// Count existing ADRs to generate number
const files = app.vault.getFiles().filter(f => f.path.includes("decisions/ADR-"));
const num = String(files.length + 1).padStart(3, "0");

const fileName = "ADR-" + num + "-" + title.toLowerCase().replace(/\s+/g, "-");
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

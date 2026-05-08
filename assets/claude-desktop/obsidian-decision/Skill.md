---
name: obsidian-decision
description: "Create an Architecture Decision Record (ADR) in the Obsidian vault. Use this skill when the user mentions technical decisions, architecture choices, 'we decided to', 'ADR', 'document this decision', trade-off analysis, or 'why did we choose X'. Also use for recording any important decision with context and alternatives."
---

# Record Decision (ADR) — Obsidian Second Brain

Create an Architecture Decision Record using the Obsidian MCP.

## Steps

1. Ask which project — list folders in `01-Projects/` via MCP
2. Ask for the decision title
3. Ask for context: what problem are we solving?
4. Ask for the decision: what did we decide?
5. Ask for alternatives considered (at least one, with pros/cons)
6. Count existing ADRs in `01-Projects/{project}/decisions/` to generate the next number (ADR-001, ADR-002, etc.) — count per project, not globally
7. Create the ADR:

```markdown
---
type: decision
date: {today YYYY-MM-DD}
project: {project}
status: accepted
tags: [adr, decision, {project}]
---

# ADR-{NNN}: {Title}

**Status:** Accepted
**Date:** {YYYY-MM-DD}
**Project:** {project}
**Decision makers:** {ask or infer}

## Context
{context}

## Decision
{decision}

## Alternatives Considered
{alternatives with pros/cons for each}

## Consequences
### Positive
-
### Negative
-
### Risks
-

## References
-
```

8. Save to `01-Projects/{project}/decisions/ADR-{NNN}-{slug}.md`

# Skill: Record Decision (ADR)

Create an Architecture Decision Record for a project.

## Steps

1. Ask which project (list available projects from `01-Projects/` folders)
2. Ask for the decision title
3. Ask for context: what problem are we solving?
4. Ask for the decision: what did we decide?
5. Ask for alternatives considered (at least one)
6. Count existing ADRs in `01-Projects/{project}/decisions/` to generate the next number
7. Create the ADR with this structure:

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
{alternatives with pros/cons}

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

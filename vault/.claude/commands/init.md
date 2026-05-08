# Skill: Initialize New Project

Create a new project with the full folder structure.

## Steps

1. Ask for the project name (slug format: lowercase, hyphens allowed, no spaces)
2. Ask for a short description of the project
3. Validate the project name:
   - Only letters, numbers, hyphens, and underscores
   - Must not already exist in `01-Projects/`
4. Create the full folder structure:
   ```
   01-Projects/{project-name}/
     meetings/README.md
     prds/README.md
     dailys/README.md
     planning/README.md
     decisions/README.md
     tickets/README.md
     _overview.md
   ```
5. Create `_overview.md` with:
   ```markdown
   ---
   type: project
   project: {project-name}
   status: active
   created: {YYYY-MM-DD}
   ---

   # {project-name}

   ## Description
   {description}

   ## Links
   - PRD:
   - Repo:
   - Staging:
   - Production:

   ## Team
   -

   ## Key Decisions
   <!-- Link ADRs here as they are created -->
   ```
6. Create README.md files in each subdirectory with a brief description
7. Update `.claude/CLAUDE.md` to add the new project to the "Active Projects" section
8. Confirm to the user what was created and suggest next steps:
   - Create a meeting with `/meeting`
   - Create a ticket with `/ticket`
   - Record a decision with `/decision`

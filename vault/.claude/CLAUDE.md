# Obsidian Second Brain — Vault Context

## Owner
- Name: {{USER_NAME}}

## About this vault
This is a personal knowledge management vault using PARA methodology + Zettelkasten.
It's connected to Claude Code via MCP (obsidian-mcp) and uses Dataview, Tasks, Templater, and Git plugins.

## Vault Structure

```
00-Inbox/          → Captura rápida, notas sin procesar
01-Projects/       → Proyectos activos con subcarpetas
02-Areas/          → Áreas de responsabilidad continua
03-Resources/      → Recursos de referencia, research, arquitectura
04-Archive/        → Proyectos terminados o pausados
05-Knowledge/      → Notas atómicas tipo Zettelkasten
Calendar/          → Daily notes y periodic notes
Templates/         → Templates de Templater
System/            → Guías, configuración, diagramas
```

## Active Projects

<!-- BEGIN MANAGED PROJECTS -->
- No hay proyectos configurados. Usá /init para crear uno.
<!-- END MANAGED PROJECTS -->

## Team Members

<!-- BEGIN MANAGED TEAM -->
- (no team members configurados)
<!-- END MANAGED TEAM -->

## Slash Commands Available

| Command | Description |
|---------|-------------|
| `/today` | Crear o abrir la daily note de hoy |
| `/meeting` | Crear nota de meeting para un proyecto |
| `/ticket` | Crear ticket/task para un proyecto |
| `/capture` | Captura rápida al inbox |
| `/inbox` | Procesar notas del inbox |
| `/decision` | Registrar una decisión técnica (ADR) |
| `/status` | Ver estado del vault y proyectos |
| `/wrapup` | Resumen de fin de día |
| `/notion-sync` | Sincronizar una nota con Notion |
| `/init` | Crear un nuevo proyecto con estructura completa |
| `/setup-guide` | Asistente de onboarding y configuración manual |

## Templates (Templater)

| Template | Trigger |
|----------|---------|
| Meeting | Nueva nota en `*/meetings/` |
| Daily_Standup | Nueva nota en `Calendar/` (standup) |
| Personal_Daily | Nueva nota en `Calendar/` (personal) |
| Ticket | Nueva nota en `*/tickets/` |
| ADR | Nueva nota en `*/decisions/` |
| New_Project | Creación de proyecto vía `/init` |

## Conventions

### File naming
- Meetings: `YYYY-MM-DD-meeting-topic.md`
- Dailys: `YYYY-MM-DD.md`
- Tickets: `TICKET-short-description.md`
- ADRs: `ADR-NNN-title.md`

### Frontmatter
All notes should have frontmatter with at minimum:
- `type`: meeting, daily, ticket, decision, capture, project
- `date`: YYYY-MM-DD
- `project`: project slug (when applicable)
- `status`: active, done, blocked, archived (when applicable)
- `tags`: relevant tags as array

### Task format
Use standard Obsidian Tasks format:
- `- [ ] Task description` — pending
- `- [x] Task description` — done
- `- [ ] Task description 📅 2024-12-20` — with due date
- `- [ ] Task description ⏫` — high priority

### Links
- Use `[[wikilinks]]` for internal references
- Use `[[note|display text]]` for custom display text
- Tag with `#tag` for categorization

## MCP Servers

- **obsidian**: Read/write/search notes in this vault (if configured)
- **granola**: Import meeting transcriptions (if configured)
- **notion**: Sync content with Notion workspace (if configured)

## Important Rules

1. Always use the vault's folder structure — don't create notes in the root
2. Every note must have frontmatter with `type` and `date`
3. When creating meetings, always ask which project
4. Use templates — don't create notes from scratch
5. Process inbox daily — notes shouldn't live there more than 24h
6. Link related notes with wikilinks
7. Archive completed projects, don't delete them

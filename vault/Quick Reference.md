---
type: system
tags: [system, reference]
---

# Quick Reference

## Slash Commands (Claude Code)

| Command | Qué hace | Cuándo usarlo |
|---------|----------|---------------|
| `/today` | Crea o abre la daily note | Al empezar el día |
| `/meeting` | Crea nota de meeting | Antes o después de una reunión |
| `/ticket` | Crea ticket para un proyecto | Cuando surge una tarea concreta |
| `/capture` | Captura rápida al inbox | Idea suelta, algo que no querés perder |
| `/inbox` | Procesa notas del inbox | Al final del día o cuando se acumulan |
| `/decision` | Registra un ADR | Decisión técnica importante |
| `/status` | Estado del vault | Para ver cómo estás |
| `/wrapup` | Resumen de fin de día | Al cerrar el día |
| `/notion-sync` | Sync con Notion | Cuando necesitás compartir algo |
| `/init` | Crea proyecto nuevo | Cuando arranca un proyecto |
| `/setup-guide` | Asistente de configuración | Para revisar qué falta configurar |
| `/vault-save` | Guarda en vault (global) | Desde cualquier repo |

## Estructura de Carpetas

```
00-Inbox/          → Captura rápida
01-Projects/       → Proyectos activos
  {project}/
    meetings/      → Notas de reuniones
    prds/          → Product Requirements
    dailys/        → Daily standups
    planning/      → Planificación
    decisions/     → ADRs
    tickets/       → Tickets y tareas
02-Areas/          → Responsabilidades continuas
03-Resources/      → Material de referencia
04-Archive/        → Proyectos terminados
05-Knowledge/      → Notas Zettelkasten
Calendar/          → Daily notes
Templates/         → Templates de Templater
System/            → Guías y configuración
```

## Naming Conventions

| Tipo | Formato | Ejemplo |
|------|---------|---------|
| Daily | `YYYY-MM-DD.md` | `2024-12-20.md` |
| Meeting | `YYYY-MM-DD-topic.md` | `2024-12-20-sprint-review.md` |
| Ticket | `TICKET-slug.md` | `TICKET-fix-auth-flow.md` |
| ADR | `ADR-NNN-title.md` | `ADR-001-use-postgres.md` |
| Project | `_overview.md` | `01-Projects/my-app/_overview.md` |

## Frontmatter Requerido

```yaml
---
type: meeting | daily | ticket | decision | capture | project
date: YYYY-MM-DD
project: project-slug    # cuando aplica
status: active | done | blocked | archived | open
tags: [tag1, tag2]
---
```

## Task Format

```markdown
- [ ] Tarea pendiente
- [x] Tarea completada
- [ ] Tarea con fecha 📅 2024-12-20
- [ ] Tarea urgente ⏫
- [ ] Tarea alta prioridad 🔼
- [ ] Tarea baja prioridad 🔽
```

## Atajos de Obsidian

| Atajo | Acción |
|-------|--------|
| `Cmd + P` | Command palette |
| `Cmd + O` | Quick switcher (buscar nota) |
| `Cmd + Shift + F` | Buscar en todo el vault |
| `Cmd + E` | Toggle edit/preview |
| `Cmd + N` | Nueva nota |
| `[[` | Crear wikilink |
| `Cmd + T` | Nueva tab |
| `Cmd + Click` | Abrir link en nueva tab |

## Configuración manual post-setup

Corré `/setup-guide` en Claude Code para ver qué falta configurar, o consultá:
- [[plugin-setup-guide]] — Plugins de Obsidian
- [[guia-obsidian-second-brain]] — Guía de uso diario

## Tips

- **Siempre usá los commands** — no crees notas manualmente
- **Procesá el inbox diario** — las notas no deberían quedar más de 24h
- **Linkeá todo** — usá `[[wikilinks]]` para conectar ideas
- **Un ticket = una tarea** — no mezcles varios temas en un ticket
- **Las decisions son para siempre** — documentá el contexto completo
- **El Dashboard es tu homepage** — abrilo al empezar el día

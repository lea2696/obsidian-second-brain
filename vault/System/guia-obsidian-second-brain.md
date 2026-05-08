---
type: system
tags: [system, guide]
---

# Guía de Uso — Obsidian Second Brain

Esta guía explica cómo usar el vault día a día.

Para la instalación y configuración de plugins, ver [[plugin-setup-guide]].

---

## Filosofía del Sistema

Este vault combina dos metodologías:

1. **PARA** (Projects, Areas, Resources, Archive) — para organizar por acción
2. **Zettelkasten** — para construir conocimiento interconectado

La idea es simple: todo lo que capturás pasa por el inbox, se procesa, y termina en su lugar correcto. Las notas se conectan entre sí con wikilinks, y el Dashboard te muestra el estado general.

## Flujo Diario

### Al empezar el día
1. Abrí el Dashboard — mirá inbox pendiente y tareas vencidas
2. Corré `/today` en Claude Code — te crea la daily note con tareas pendientes

### Durante el día
- **Reunión?** → `/meeting` — te pide proyecto y crea la nota
- **Idea suelta?** → `/capture` — va al inbox para procesar después
- **Tarea nueva?** → `/ticket` — crea ticket en el proyecto
- **Decisión técnica?** → `/decision` — documenta el ADR

### Al cerrar el día
1. Corré `/wrapup` — genera resumen del día
2. Corré `/inbox` si hay notas pendientes
3. El plugin Git hace backup automático

## Cuándo usar Obsidian vs Claude Code

| Acción | Herramienta |
|--------|-------------|
| Escribir notas largas | Obsidian |
| Crear notas rápidas | Claude Code (`/capture`) |
| Buscar algo en el vault | Claude Code o Obsidian (Cmd+Shift+F) |
| Ver el Dashboard | Obsidian (Dataview necesita el plugin) |
| Organizar notas | Claude Code (`/inbox`) |
| Crear estructura | Claude Code (`/init`, `/meeting`, etc.) |
| Leer y reflexionar | Obsidian |

## Procesamiento del Inbox

El inbox es temporal. Las notas deberían procesarse en 24 horas. Usá `/inbox` y para cada nota decidí:

- **Proyecto** → moverla a `01-Projects/{project}/{categoría}/`
- **Área** → moverla a `02-Areas/`
- **Recurso** → moverla a `03-Resources/`
- **Knowledge** → convertirla en nota atómica en `05-Knowledge/`
- **Archivar** → moverla a `04-Archive/`
- **Eliminar** → si ya no sirve

## Tips

- **Linkeá todo:** Cada vez que mencionás un concepto, persona, o proyecto, usá `[[wikilinks]]`
- **Una idea por nota en Knowledge:** No hagas notas largas — dividí en ideas atómicas
- **Usá tags en el frontmatter:** `tags: [tag1, tag2]` — no inline
- **El Dashboard es tu homepage:** Configuralo como startup page en Obsidian

---
type: dashboard
tags: [system, dashboard]
---

# Dashboard

## Inbox
> Notes pendientes de procesar. Usá `/inbox` para procesarlas.

```dataview
TABLE date AS "Fecha", tags AS "Tags"
FROM "00-Inbox"
WHERE type = "capture" OR file.name != "README"
SORT date DESC
```

---

## Tasks Pendientes
> Todas las tareas abiertas agrupadas por proyecto.

```dataview
TASK
FROM "01-Projects"
WHERE !completed
GROUP BY file.folder
SORT priority DESC
```

---

## Tasks Vencidas
> Tareas con fecha pasada que siguen abiertas.

```dataview
TASK
FROM "01-Projects"
WHERE !completed AND due < date(today)
SORT due ASC
```

---

## Meetings Recientes
> Últimos 10 meetings en todos los proyectos.

```dataview
TABLE project AS "Proyecto", date AS "Fecha", file.folder AS "Ubicación"
FROM "01-Projects"
WHERE type = "meeting"
SORT date DESC
LIMIT 10
```

---

## Tickets Abiertos
> Tickets con status "open" en todos los proyectos.

```dataview
TABLE project AS "Proyecto", priority AS "Prioridad", date AS "Creado"
FROM "01-Projects"
WHERE type = "ticket" AND status = "open"
SORT priority DESC
```

---

## Decisiones Recientes
> Últimos ADRs registrados.

```dataview
TABLE project AS "Proyecto", status AS "Estado", date AS "Fecha"
FROM "01-Projects"
WHERE type = "decision"
SORT date DESC
LIMIT 10
```

---

## Proyectos Activos
> Overview de todos los proyectos activos.

```dataview
TABLE status AS "Estado", date AS "Creado"
FROM "01-Projects"
WHERE type = "project" AND status = "active"
SORT file.name ASC
```

---

## Knowledge Base
> Últimas notas de conocimiento agregadas.

```dataview
TABLE tags AS "Tags", date AS "Fecha"
FROM "05-Knowledge"
WHERE file.name != "README"
SORT date DESC
LIMIT 15
```

---

## Actividad de la Semana
> Notas creadas en los últimos 7 días.

```dataview
TABLE type AS "Tipo", project AS "Proyecto", file.folder AS "Ubicación"
FROM ""
WHERE date >= date(today) - dur(7 days) AND file.name != "README" AND file.name != "Dashboard"
SORT date DESC
```

---

## Stats Rápidas

| Metric | Query |
|--------|-------|
| Notas en Inbox | `$= dv.pages('"00-Inbox"').where(p => p.file.name !== "README").length` |
| Proyectos activos | `$= dv.pages('"01-Projects"').where(p => p.type === "project" && p.status === "active").length` |
| Tickets abiertos | `$= dv.pages('"01-Projects"').where(p => p.type === "ticket" && p.status === "open").length` |
| Knowledge notes | `$= dv.pages('"05-Knowledge"').where(p => p.file.name !== "README").length` |

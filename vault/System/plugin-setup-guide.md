---
type: system
tags: [system, setup, plugins]
---

# Plugin Setup Guide

Guía paso a paso para instalar y configurar los plugins necesarios.

## Plugins Requeridos

### 1. Dataview

El motor de queries que alimenta el Dashboard.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Dataview"
3. Install → Enable

**Configurar:**
1. Settings → Dataview
2. Enable JavaScript Queries: **ON**
3. Enable Inline JavaScript Queries: **ON**
4. Enable Inline Field Highlighting: **ON**

### 2. Tasks

Gestión avanzada de tareas con fechas, prioridades, y recurrencia.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Tasks"
3. Install → Enable

**Configurar:**
- La configuración default funciona bien
- Verificá que "Global task filter" esté vacío

### 3. Templater

Templates con lógica de programación (prompts, suggesters, file operations).

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Templater"
3. Install → Enable

**Configurar:**
1. Settings → Templater
2. Template folder location: `Templates`
3. Trigger Templater on new file creation: **ON**
4. Enable Folder Templates:
   - Folder: `Calendar` → Template: `Templates/Personal_Daily.md`

> **Nota:** No uses `Calendar/` con la barra al final, solo `Calendar`.

### 4. Calendar

Vista de calendario para navegar daily notes.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Calendar"
3. Install → Enable

**Configurar:**
- La configuración default funciona bien
- Aparece como un panel lateral

### 5. Periodic Notes

Creación automática de notas diarias, semanales, y mensuales.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Periodic Notes"
3. Install → Enable

**Configurar:**
1. Settings → Periodic Notes
2. Daily Notes:
   - Format: `YYYY-MM-DD`
   - Daily Note Template: `Templates/Personal_Daily.md`
   - New File Location: `Calendar`
3. **IMPORTANTE:** Desactivá el plugin core "Daily Notes" para evitar conflictos:
   - Settings → Core plugins → Daily Notes → **OFF**

### 6. QuickAdd

Macros y captura rápida desde command palette.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "QuickAdd"
3. Install → Enable

**Configurar (opcional):**
- Podés crear macros para las acciones más frecuentes
- Ejemplo: macro "Quick Capture" que crea una nota en el inbox

### 7. Git (Obsidian Git)

Auto-backup del vault a GitHub.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Obsidian Git"
3. Install → Enable

**Configurar:**
1. Settings → Obsidian Git
2. Auto backup interval: `30` (minutos)
3. Auto pull on startup: **ON**
4. Commit message: `vault backup: {{date}}`
5. Push on backup: **ON**

**Pre-requisito:** El vault debe tener un remote de Git configurado:
```bash
cd /path/to/vault
git init
git remote add origin git@github.com:tu-usuario/tu-vault.git
git add -A && git commit -m "Initial vault"
git push -u origin main
```

---

## Plugins Opcionales Recomendados

### Kanban
Vista kanban para tickets y tareas.

### Excalidraw
Diagramas y sketches dentro del vault.

### Admonition / Callouts
Cajas de información estilizadas (ya viene built-in en Obsidian).

---

## Troubleshooting

### "Template folder doesn't exist"
- Verificá que la carpeta `Templates` existe en el vault
- En Templater settings, usá `Templates` (sin barra al final)

### "Folder not found in vault"
- Para Periodic Notes, usá `Calendar` (no `Calendar/`)
- Verificá que la carpeta existe

### Dataview muestra código raw
- Verificá que Dataview está activado (Settings → Community plugins)
- Reiniciá Obsidian después de instalar

### Templater no procesa variables
- Verificá que "Trigger Templater on new file creation" está **ON**
- Si creaste la nota manualmente, usá Cmd+P → "Templater: Replace templates in active file"

### Tasks muestra attendees como tareas
- En las meeting notes, usá texto plano para attendees, no checkboxes
- Las checkboxes solo se usan para action items

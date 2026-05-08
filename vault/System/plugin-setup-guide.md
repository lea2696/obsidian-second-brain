---
type: system
tags: [system, setup, plugins]
---

# Plugin Setup Guide

Guía paso a paso para instalar y configurar los plugins necesarios.

> **Tip:** Corré `/setup-guide` en Claude Code para un asistente interactivo que te ayuda a revisar qué tenés configurado.

## Prerrequisito: Habilitar Community Plugins

1. Settings (engranaje, abajo a la izquierda)
2. Community plugins
3. "Turn on community plugins"
4. Aceptar el warning

## Plugins Requeridos

### 1. Dataview

El motor de queries que alimenta el Dashboard.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Dataview" (por Michael Brenan)
3. Install → Enable

**Configurar:**
1. Settings → Community plugins → Dataview (ícono de engranaje)
2. Enable JavaScript Queries: **ON**
3. Enable Inline JavaScript Queries: **ON**
4. Enable Inline Field Highlighting: **ON**
5. Refresh Interval: 5000 (5 segundos, o lo que prefieras)

**Verificar:** Abrí `Dashboard.md` — deberías ver tablas renderizadas (vacías si no hay datos, pero no el código raw).

### 2. Tasks

Gestión avanzada de tareas con fechas, prioridades, y recurrencia.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Tasks" (por Martin Schenck y Clare Macrae)
3. Install → Enable

**Configurar:**
- La configuración default funciona bien
- Verificá que "Global task filter" esté vacío

### 3. Templater

Templates con lógica de programación (prompts, suggesters, file operations).

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Templater" (por SilentVoid13)
3. Install → Enable

**Configurar:**
1. Settings → Templater
2. Template folder location: `Templates`
   - IMPORTANTE: escribí `Templates` sin barra al final
3. Trigger Templater on new file creation: **ON**
4. Enable Folder Templates (scroll hacia abajo):
   - Add new: Folder = `Calendar`, Template = `Templates/Personal_Daily.md`

> **Nota:** No uses `Calendar/` con la barra al final, solo `Calendar`.

**Verificar:** Creá una nota en Calendar/ — debería auto-completarse con el template de Personal Daily.

### 4. Calendar

Vista de calendario para navegar daily notes.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Calendar" (por Liam Cain)
3. Install → Enable

**Configurar:**
- La configuración default funciona bien
- Aparece como un panel lateral
- Si no lo ves: clic derecho en el sidebar → "Calendar"

### 5. Periodic Notes

Creación automática de notas diarias, semanales, y mensuales.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Periodic Notes" (por Liam Cain)
3. Install → Enable

**Configurar:**
1. Settings → Periodic Notes
2. Daily Notes: **ON**
   - Format: `YYYY-MM-DD`
   - Daily Note Template: `Templates/Personal_Daily.md`
   - New File Location: `Calendar`
3. **IMPORTANTE:** Desactivá el plugin core "Daily Notes" para evitar conflictos:
   - Settings → Core plugins → Daily Notes → **OFF**

### 6. QuickAdd (opcional)

Macros y captura rápida desde command palette.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "QuickAdd" (por Christian B. B. Houmann)
3. Install → Enable

**Configurar (opcional):**
- Podés crear macros para las acciones más frecuentes

### 7. Git — Obsidian Git (opcional)

Auto-backup del vault a GitHub.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Obsidian Git" (por Vinzent)
3. Install → Enable

**Pre-requisito:** El vault debe tener Git inicializado y un remote configurado:
```bash
cd /path/to/vault
git init
git add -A && git commit -m "Initial vault"
git remote add origin git@github.com:tu-usuario/tu-vault.git
git push -u origin main
```

**Configurar:**
1. Settings → Obsidian Git
2. Vault backup interval (minutes): `30`
3. Auto pull interval (minutes): `0` (o `60` si usás el vault desde otra máquina)
4. Commit message on manual backup/commit: `vault backup: {{date}}`
5. Push on backup: **ON**
6. Pull updates on startup: **ON**

**.gitignore recomendado** para el vault:
```
.obsidian/workspace.json
.obsidian/workspace-mobile.json
.obsidian/plugins/recent-files-obsidian/data.json
.trash/
.DS_Store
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

## Configuración de MCPs

Los MCPs se configuran fuera de Obsidian, en la terminal.

### Obsidian MCP (recomendado)
Conecta Claude Code con tu vault para leer/escribir notas:
```bash
claude mcp add obsidian -- npx -y obsidian-mcp /path/to/tu/vault
```

### Granola MCP (opcional)
Importa transcripciones de meetings desde Granola:
```bash
claude mcp add granola -- npx -y @anthropic-ai/claude-code-mcp-server --server=granola
```

### Notion MCP (opcional)
Sincroniza notas con tu workspace de Notion:
1. Abrí https://claude.ai/settings
2. Andá a "Connected Apps" → "Notion"
3. Autorizá el acceso a tu workspace

---

## Skill global vault-save (opcional)

Permite guardar notas en el vault desde cualquier proyecto o repo:
```bash
# Copiar la skill desde el repo del starter kit
cp skills/vault-save.md ~/.claude/commands/vault-save.md

# Editar y reemplazar {{VAULT_PATH}} con la ruta real del vault
```

Después podés usar `/vault-save` desde cualquier directorio en Claude Code.

---

## kepano/obsidian-skills (opcional)

Skills adicionales para Claude Code + Obsidian:
```bash
git clone https://github.com/kepano/obsidian-skills.git /tmp/obsidian-skills
cp /tmp/obsidian-skills/commands/*.md /path/to/vault/.claude/commands/
rm -rf /tmp/obsidian-skills
```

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
- Verificá que "Enable JavaScript Queries" está ON
- Reiniciá Obsidian después de instalar

### Templater no procesa variables
- Verificá que "Trigger Templater on new file creation" está **ON**
- Si creaste la nota manualmente, usá Cmd+P → "Templater: Replace templates in active file"

### Tasks muestra attendees como tareas
- En las meeting notes, usá texto plano para attendees, no checkboxes
- Las checkboxes solo se usan para action items

### Slash commands no aparecen en Claude Code
- Verificá que estás en el directorio del vault
- Verificá que `.claude/commands/` existe y tiene archivos `.md`

### MCPVault no conecta
- Verificá con: `claude mcp list`
- Si no aparece, agregalo: `claude mcp add obsidian -- npx -y obsidian-mcp /path/to/vault`
- Verificá que `npx` está disponible: `which npx`

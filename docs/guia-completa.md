# Guía Completa — Obsidian Second Brain

> Tu segundo cerebro: un vault de Obsidian conectado con Claude Code, MCPs, y automatización.

---

## Tabla de Contenidos

1. [Qué es esto](#qué-es-esto)
2. [Qué vas a tener al final](#qué-vas-a-tener-al-final)
3. [Prerequisitos](#prerequisitos)
4. [Instalación](#instalación)
5. [Configuración de Obsidian](#configuración-de-obsidian)
6. [Configuración de MCPs](#configuración-de-mcps)
7. [Cómo usar el sistema](#cómo-usar-el-sistema)
8. [Ejemplo de día completo](#ejemplo-de-día-completo)
9. [Git backup](#git-backup)
10. [Kepano obsidian-skills](#kepano-obsidian-skills)
11. [Troubleshooting](#troubleshooting)
12. [Next steps](#next-steps)

---

## Qué es esto

Obsidian Second Brain es un starter kit que te da un vault de Obsidian pre-configurado y conectado con Claude Code. La idea es que en 10 minutos tengas un sistema completo para:

- Tomar notas de reuniones con un solo comando
- Trackear tickets y tareas por proyecto
- Documentar decisiones técnicas (ADRs)
- Capturar ideas rápidas desde cualquier lugar
- Tener un dashboard en vivo con el estado de todo
- Hacer backup automático a GitHub

**El problema que resuelve:** la información se pierde entre Slack, emails, docs sueltos, y la memoria. Este sistema centraliza todo en un vault local que es tuyo, rápido, y conectado con las herramientas que ya usás.

**Cómo funciona:** Obsidian maneja la UI y la organización visual. Claude Code maneja la creación y automatización a través de slash commands. Los MCPs conectan fuentes externas (Granola para meetings, Notion para docs compartidos). Todo se guarda como archivos Markdown planos en tu disco.

---

## Qué vas a tener al final

Después del setup vas a tener:

### Estructura de carpetas (PARA + Zettelkasten)
```
00-Inbox/          → Captura rápida, notas sin procesar
01-Projects/       → Proyectos activos con subcarpetas completas
02-Areas/          → Áreas de responsabilidad continua
03-Resources/      → Material de referencia, research, arquitectura
04-Archive/        → Proyectos terminados o pausados
05-Knowledge/      → Notas atómicas tipo Zettelkasten
Calendar/          → Daily notes
Templates/         → Templates de Templater
System/            → Guías y configuración
```

### 10 Slash Commands para Claude Code
| Command | Qué hace |
|---------|----------|
| `/today` | Crea o abre la daily note de hoy |
| `/meeting` | Crea nota de meeting para un proyecto |
| `/ticket` | Crea ticket/task para un proyecto |
| `/capture` | Captura rápida al inbox |
| `/inbox` | Procesa notas del inbox |
| `/decision` | Registra una decisión técnica (ADR) |
| `/status` | Ver estado del vault y proyectos |
| `/wrapup` | Resumen de fin de día |
| `/notion-sync` | Sincronizar una nota con Notion |
| `/init` | Crear un nuevo proyecto con estructura |

### 6 Templates de Templater
- Meeting — con project suggester dinámico
- Daily Standup — con secciones de equipo
- Personal Daily — reflexión personal
- Ticket — con frontmatter y project suggester
- ADR — Architecture Decision Record completo
- New Project — crea toda la estructura de un proyecto

### Dashboard con Dataview
Un archivo que muestra en vivo:
- Notas en el inbox pendientes
- Tareas pendientes por proyecto
- Tareas vencidas
- Meetings recientes
- Tickets abiertos
- Decisiones recientes
- Stats rápidas

### Skills globales
- `vault-save` — guardá notas en el vault desde cualquier proyecto/repo
- Skill para Claude Desktop app

---

## Prerequisitos

Antes de arrancar necesitás tener instalado:

### Obligatorios
1. **macOS** — el script está pensado para Mac (Linux debería funcionar con ajustes menores)
2. **Obsidian** — descargalo de https://obsidian.md (es gratis)
3. **Claude Code** — instalalo con:
   ```bash
   # Si tenés npm
   npm install -g @anthropic-ai/claude-code

   # Si tenés brew
   brew install claude-code
   ```
4. **Una cuenta de Anthropic** — con acceso a Claude (https://console.anthropic.com)

### Opcionales pero recomendados
5. **Git** — para backup automático (viene con Xcode Command Line Tools)
6. **Node.js / npm** — para los MCPs que usan npx
7. **Granola** — para importar transcripciones de meetings (https://granola.ai)
8. **Notion** — si querés sincronizar notas con tu workspace

### Verificar prerequisitos

```bash
# Verificar que tenés todo
obsidian --version  # o verificá que la app está instalada
claude --version
git --version
node --version
npx --version
```

Si `claude` no está instalado, seguí las instrucciones en https://docs.anthropic.com/en/docs/claude-code.

---

## Instalación

### Opción A: Setup automático (recomendado)

```bash
# 1. Clonar el repo
git clone https://github.com/lea2696/obsidian-second-brain.git
cd obsidian-second-brain

# 2. Correr el setup
./setup.sh
```

El script te va a preguntar:
1. **Tu nombre** — se usa en CLAUDE.md
2. **Dónde crear el vault** — default: `~/Obsidian/Work`
3. **Proyectos activos** — separados por coma (ej: `endeavor, meli, reader-copilot`)
4. **Team members** — separados por coma (opcional)
5. **MCPs** — cuáles querés configurar
6. **Skills adicionales** — kepano/obsidian-skills y vault-save global

Al final te muestra un resumen de todo lo que creó.

### Opción B: Setup manual

Si preferís hacerlo a mano:

```bash
# 1. Clonar el repo
git clone https://github.com/lea2696/obsidian-second-brain.git
cd obsidian-second-brain

# 2. Copiar el vault al destino
cp -R vault/ ~/Obsidian/Work/

# 3. Crear carpetas de proyecto (repetir para cada proyecto)
mkdir -p ~/Obsidian/Work/01-Projects/mi-proyecto/{meetings,prds,dailys,planning,decisions,tickets}

# 4. Editar CLAUDE.md
# Abrí ~/Obsidian/Work/.claude/CLAUDE.md y reemplazá:
# {{USER_NAME}} → tu nombre
# {{PROJECTS}} → lista de proyectos
# {{TEAM_MEMBERS}} → lista de team members

# 5. Editar templates
# En Templates/Meeting.md y Templates/Daily_Standup.md
# Reemplazá {{TEAM_MEMBERS}} con los nombres de tu equipo entre comillas
# Ejemplo: "Sandy", "Helen", "Carla"

# 6. Configurar MCPVault
# Agregá a ~/.claude/settings.json:
# {
#   "mcpServers": {
#     "obsidian": {
#       "command": "npx",
#       "args": ["-y", "obsidian-mcp", "~/Obsidian/Work"]
#     }
#   }
# }

# 7. (Opcional) Instalar vault-save global
cp skills/vault-save.md ~/.claude/commands/vault-save.md
# Editá el archivo y reemplazá {{VAULT_PATH}} con la ruta de tu vault
```

---

## Configuración de Obsidian

Después de correr el setup, abrí Obsidian y seleccioná tu vault:

1. Abrí Obsidian
2. Si es la primera vez: "Open folder as vault"
3. Si ya tenés otros vaults: clic en el ícono del vault (esquina inferior izquierda) → "Open another vault" → "Open folder as vault"
4. Navegá hasta la carpeta del vault (ej: `~/Obsidian/Work`)
5. Click "Open"

### Community Plugins

Primero tenés que habilitar community plugins:

1. Settings (engranaje, abajo a la izquierda)
2. Community plugins
3. "Turn on community plugins"
4. Aceptar el warning

### Plugin 1: Dataview

**Qué hace:** Permite hacer queries SQL-like sobre tus notas. Es lo que alimenta el Dashboard.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Dataview" (por Michael Brenan)
3. Install → Enable

**Configurar:**
1. Settings → Community plugins → Dataview (ícono de engranaje)
2. **Enable JavaScript Queries:** ON
3. **Enable Inline JavaScript Queries:** ON
4. **Enable Inline Field Highlighting:** ON
5. **Refresh Interval:** 5000 (5 segundos, o lo que prefieras)

**Verificar:** Abrí Dashboard.md — deberías ver tablas y listas renderizadas (si no hay datos, las tablas van a estar vacías pero NO deberías ver el código raw de los queries).

### Plugin 2: Tasks

**Qué hace:** Agrega funcionalidad avanzada a las checkboxes de Markdown — fechas, prioridades, recurrencia.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Tasks" (por Martin Schenck y Clare Macrae)
3. Install → Enable

**Configurar:**
- La configuración default funciona bien
- Verificá que "Global task filter" esté vacío (Settings → Tasks)

**Formato de tareas:**
```markdown
- [ ] Tarea pendiente
- [x] Tarea completada
- [ ] Con fecha 📅 2024-12-20
- [ ] Urgente ⏫
- [ ] Prioridad alta 🔼
- [ ] Prioridad baja 🔽
- [ ] Recurrente 🔁 every week
```

### Plugin 3: Templater

**Qué hace:** Templates con lógica de programación — prompts interactivos, suggesters, operaciones de archivos.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Templater" (por SilentVoid13)
3. Install → Enable

**Configurar:**
1. Settings → Templater
2. **Template folder location:** `Templates`
   - IMPORTANTE: escribí `Templates` sin barra al final
3. **Trigger Templater on new file creation:** **ON**
   - Esto hace que cuando crees una nota nueva, Templater procese las variables automáticamente
4. **Enable Folder Templates** (scroll hacia abajo):
   - Add new: Folder = `Calendar`, Template = `Templates/Personal_Daily.md`
   - Esto hace que cada nota creada en Calendar/ use el template automáticamente

**Verificar:** Creá una nota en Calendar/ — debería auto-completarse con el template de Personal Daily.

### Plugin 4: Calendar

**Qué hace:** Muestra un calendario en el sidebar para navegar tus daily notes.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Calendar" (por Liam Cain)
3. Install → Enable

**Configurar:**
- Aparece como un panel en el sidebar derecho
- Si no lo ves, hacé clic derecho en el sidebar → "Calendar"
- Clickeá en una fecha para abrir o crear la daily note de ese día

### Plugin 5: Periodic Notes

**Qué hace:** Gestiona la creación de notas periódicas (diarias, semanales, mensuales).

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Periodic Notes" (por Liam Cain)
3. Install → Enable

**Configurar:**
1. Settings → Periodic Notes
2. **Daily Notes:** ON
   - Format: `YYYY-MM-DD`
   - Daily Note Template: `Templates/Personal_Daily.md`
   - New File Location: `Calendar`

**IMPORTANTE — Desactivar Daily Notes nativo:**
1. Settings → Core plugins (arriba de todo)
2. Buscar "Daily notes"
3. **Apagarlo (OFF)**
4. Periodic Notes reemplaza esta funcionalidad y es más configurable

### Plugin 6: QuickAdd

**Qué hace:** Macros y captura rápida desde el command palette.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "QuickAdd" (por Christian B. B. Houmann)
3. Install → Enable

**Configurar (opcional):**
Podés crear macros para acciones frecuentes. Ejemplo — macro de captura rápida:
1. Settings → QuickAdd
2. Nombre: "Quick Capture"
3. Type: Template
4. Template Path: `Templates/Personal_Daily.md`
5. Activar como command para acceso desde Cmd+P

### Plugin 7: Git (Obsidian Git)

**Qué hace:** Auto-commit y push a GitHub cada X minutos.

**Instalar:**
1. Settings → Community plugins → Browse
2. Buscar "Obsidian Git" (por Vinzent)
3. Install → Enable

**Configurar:**
1. Settings → Obsidian Git
2. **Vault backup interval (minutes):** 30
3. **Auto pull interval (minutes):** 0 (o 60 si usás el vault desde otra máquina)
4. **Commit message on manual backup/commit:** `vault backup: {{date}}`
5. **Push on backup:** ON
6. **Pull updates on startup:** ON

**Pre-requisito:** El vault necesita tener Git inicializado y un remote. Ver la sección [Git backup](#git-backup).

---

## Configuración de MCPs

Los MCP (Model Context Protocol) servers conectan a Claude con fuentes de datos externas.

### MCPVault — Obsidian MCP (obligatorio)

Este MCP le da a Claude Code acceso de lectura y escritura al vault. Sin esto, los slash commands que leen el vault no van a funcionar desde otros directorios.

**Si corriste setup.sh**, ya está configurado.

**Configuración manual:**

```bash
# Verificar si ya está configurado
cat ~/.claude/settings.json

# Si no tiene el MCP, agregalo:
# Editá ~/.claude/settings.json y agregá dentro de "mcpServers":
```

```json
{
  "mcpServers": {
    "obsidian": {
      "command": "npx",
      "args": ["-y", "obsidian-mcp", "/path/to/tu/vault"]
    }
  }
}
```

**Verificar:**
```bash
# Abrí Claude Code en cualquier directorio
claude
# Escribí algo que acceda al vault:
# "list the files in my vault's 01-Projects folder"
```

### Granola MCP (recomendado)

Granola captura y transcribe meetings automáticamente. El MCP te permite importar esas transcripciones directamente al vault.

**Prerequisito:** Tener Granola instalado y funcionando (https://granola.ai).

**Configurar:**
```bash
# Opción 1: Via claude mcp add
claude mcp add granola -- npx -y @anthropic-ai/claude-code-mcp-server --server=granola

# Opción 2: Manual en settings.json
# Agregá a mcpServers:
```

```json
{
  "granola": {
    "command": "npx",
    "args": ["-y", "@anthropic-ai/claude-code-mcp-server", "--server=granola"]
  }
}
```

**Uso:**
- Después de un meeting, usá `/meeting` en Claude Code
- Cuando te pregunte los detalles, pedile que busque la transcripción en Granola
- Claude va a importar la transcripción y crear la nota formateada

### Notion MCP (recomendado)

Notion MCP te permite leer y escribir en tu workspace de Notion.

**Configurar:**
1. Abrí https://claude.ai/settings (o la Claude Desktop app)
2. Andá a "Connected Apps"
3. Conectá "Notion"
4. Autorizá el acceso a tu workspace

**En Claude Code:**
El MCP de Notion funciona automáticamente una vez conectado. Usá `/notion-sync` para sincronizar notas.

### Skill global: vault-save

La skill `vault-save` te permite guardar notas en el vault desde cualquier proyecto o repositorio. Es especialmente útil cuando estás trabajando en código y querés documentar algo.

**Si corriste setup.sh con la opción de instalar vault-save**, ya está configurada.

**Configuración manual:**
```bash
# Copiar la skill
cp skills/vault-save.md ~/.claude/commands/vault-save.md

# Editar y reemplazar el path del vault
# Buscá {{VAULT_PATH}} y reemplazalo con la ruta real
```

**Uso:**
```
# Desde cualquier proyecto/repo:
claude
> /vault-save
# Te pregunta qué querés guardar y dónde
```

### Skill para Claude Desktop app

Para usar el sistema desde la Claude Desktop app, podés agregar la skill de vault-save:

1. Abrí Claude Desktop → Settings → Skills
2. Agregá una nueva skill
3. Copiá el contenido de `assets/obsidian-vault-save-skill.md`
4. Guardá

Ahora podés pedirle a Claude Desktop que guarde cosas en tu vault.

---

## Cómo usar el sistema

### El flujo básico

```
Reunión → /meeting → nota en 01-Projects/{project}/meetings/
Idea    → /capture → nota en 00-Inbox/
Tarea   → /ticket  → ticket en 01-Projects/{project}/tickets/
Decisión→ /decision→ ADR en 01-Projects/{project}/decisions/
```

### /today — Daily note

Creá o abrí la daily note de hoy. Si ya existe, te muestra un resumen. Si no, la crea con:
- Plan del día
- Sección de notas
- Tareas pendientes de días anteriores
- Meetings programados

**Cuándo usarlo:** Al empezar el día, siempre.

```
> /today
```

### /meeting — Meeting notes

Crea una nota de meeting completa con:
- Frontmatter con proyecto, fecha, attendees
- Secciones de agenda, notas, action items, decisiones
- Auto-rename y move al folder correcto

**Cuándo usarlo:** Antes o después de una reunión.

```
> /meeting
# Te pregunta: ¿Para qué proyecto? ¿Cuál es el tema?
```

**Tip:** Si tenés Granola, después del meeting pedile a Claude que importe la transcripción.

### /ticket — Crear ticket

Crea un ticket con frontmatter de status, prioridad, y proyecto.

**Cuándo usarlo:** Cuando surge una tarea concreta que necesita tracking.

```
> /ticket
# Te pregunta: ¿Para qué proyecto? ¿Título? ¿Prioridad?
```

**Tip:** No uses tickets para TODOs rápidos — usá checkboxes en la daily note. Los tickets son para tareas que necesitan tracking.

### /capture — Captura rápida

Manda una nota al inbox sin pensar mucho. Después la procesás.

**Cuándo usarlo:** Cuando tenés una idea y no querés interrumpir lo que estás haciendo.

```
> /capture
# O directamente: /capture "investigar caching en Redis para el endpoint de search"
```

### /inbox — Procesar inbox

Recorre las notas del inbox y te ayuda a moverlas a su lugar definitivo.

**Cuándo usarlo:** Al final del día o cuando se acumulan notas en el inbox.

```
> /inbox
# Para cada nota te pregunta: ¿a qué proyecto? ¿qué categoría? ¿o archivar?
```

### /decision — ADR

Crea un Architecture Decision Record completo.

**Cuándo usarlo:** Cuando tomás una decisión técnica importante que querés documentar.

```
> /decision
# Te pregunta: ¿proyecto? ¿título? ¿contexto? ¿alternativas?
```

**Tip:** Documentá las decisiones *cuando se toman*, no después. El contexto se pierde rápido.

### /status — Estado del vault

Muestra un resumen del estado actual: inbox, tareas, proyectos, actividad reciente.

**Cuándo usarlo:** Para tener un panorama rápido sin abrir Obsidian.

```
> /status
```

### /wrapup — Fin de día

Genera un resumen del día: qué hiciste, qué quedó pendiente, qué viene mañana.

**Cuándo usarlo:** Al cerrar el día, como último comando.

```
> /wrapup
```

### /notion-sync — Sync con Notion

Sincroniza una nota o proyecto con Notion.

**Cuándo usarlo:** Cuando necesitás compartir información con el equipo en Notion.

```
> /notion-sync
# Te pregunta: ¿qué sincronizar? ¿dónde en Notion?
```

### /init — Nuevo proyecto

Crea un proyecto nuevo con toda la estructura de carpetas.

**Cuándo usarlo:** Cuando arranca un proyecto nuevo.

```
> /init
# Te pregunta: nombre del proyecto, descripción
```

### /vault-save — Guardar desde otro repo (global)

Guarda una nota en el vault desde cualquier proyecto o repo.

**Cuándo usarlo:** Cuando estás programando y querés documentar algo.

```
# Desde cualquier repo:
> /vault-save
# Te pregunta: ¿qué guardar? ¿dónde en el vault?
```

### Tickets vs Checkboxes

**Usá checkboxes** (`- [ ] tarea`) para:
- TODOs rápidos del día
- Action items de una reunión
- Cosas que se resuelven en el mismo día

**Usá tickets** (`/ticket`) para:
- Tareas que necesitan tracking a lo largo del tiempo
- Bugs que hay que investigar
- Features que requieren planificación
- Cualquier cosa con acceptance criteria

### Dashboard

El Dashboard (Dashboard.md) es tu homepage. Mostra:
- Inbox pendiente
- Tareas abiertas y vencidas
- Meetings y tickets recientes
- Stats del vault

**Configurar como homepage:**
1. Settings → Appearance
2. O usá el plugin "Homepage" (opcional)

---

## Ejemplo de día completo

### 9:00 — Arrancar el día

```bash
cd ~/Obsidian/Work
claude
> /today
```
Claude te crea la daily note y te muestra tareas pendientes de ayer.

### 9:15 — Daily standup

```bash
> /meeting
# Proyecto: mi-proyecto
# Tema: daily standup
```
Claude crea la nota y vos completás durante el standup.

### 10:00 — Trabajar en código

Cambiás a tu repo de trabajo. Encontrás algo interesante:

```bash
cd ~/code/mi-proyecto
claude
> /vault-save
# "El endpoint de /api/search usa caching en Redis con TTL de 5 min.
#  La key es `search:{query_hash}`. Invalidation se hace en el webhook de update."
```
Claude lo guarda en `03-Resources/architecture/api-endpoints/`.

### 11:30 — Reunión con el cliente

```bash
cd ~/Obsidian/Work
claude
> /meeting
# Proyecto: mi-proyecto
# Tema: review de Q1
```
Después del meeting, le pedís que importe la transcripción de Granola.

### 14:00 — Surge una idea

```bash
> /capture "Podríamos usar WebSockets para las notificaciones en vez de polling.
> Investigar Socket.io vs native WS."
```
Va al inbox para procesar después.

### 16:00 — Decisión técnica

```bash
> /decision
# Proyecto: mi-proyecto
# Título: Usar PostgreSQL en vez de MongoDB para el módulo de analytics
# Contexto: necesitamos joins complejos y el volumen no justifica NoSQL
```

### 17:30 — Cerrar el día

```bash
> /inbox   # Procesar notas capturadas
> /wrapup  # Resumen del día
```

### Resultado del día
- 1 daily note
- 2 meeting notes
- 1 nota de arquitectura guardada
- 1 captura procesada
- 1 ADR documentado
- 1 wrapup con el resumen
- Auto-backup a GitHub cada 30 min

---

## Git backup

### Inicializar Git en el vault

```bash
cd ~/Obsidian/Work  # o donde esté tu vault

# Si el setup no lo inicializó
git init
git add -A
git commit -m "Initial vault setup"
```

### Crear repo privado en GitHub

```bash
# Con GitHub CLI
gh repo create mi-vault --private --source=. --push

# O manual
# 1. Creá un repo privado en github.com
# 2. git remote add origin git@github.com:tu-usuario/mi-vault.git
# 3. git push -u origin main
```

### Configurar auto-backup con Obsidian Git

Una vez que el vault tiene un remote:

1. Instalá el plugin Obsidian Git (ver sección de plugins)
2. Configurá:
   - Auto backup interval: 30 min
   - Push on backup: ON
   - Pull on startup: ON
3. Listo — el plugin hace commit + push cada 30 minutos

### .gitignore recomendado para el vault

El setup crea este .gitignore automáticamente:

```
.obsidian/workspace.json
.obsidian/workspace-mobile.json
.obsidian/plugins/recent-files-obsidian/data.json
.trash/
.DS_Store
```

**Nota:** NO excluyas `.obsidian/` completo — querés mantener la config de plugins en el backup.

---

## Kepano obsidian-skills

[kepano/obsidian-skills](https://github.com/kepano/obsidian-skills) es una colección de skills para usar Obsidian con Claude, creada por el diseñador de Obsidian (Steph Ango / kepano).

### Qué incluye

Skills adicionales que complementan los slash commands de este starter kit:
- Organización avanzada de notas
- Búsqueda semántica en el vault
- Refactoring de estructura
- Y más (el repo se actualiza frecuentemente)

### Instalación

**Si corriste setup.sh** y elegiste instalar obsidian-skills, ya están en `.claude/commands/`.

**Manual:**
```bash
git clone https://github.com/kepano/obsidian-skills.git /tmp/obsidian-skills
cp /tmp/obsidian-skills/commands/*.md ~/Obsidian/Work/.claude/commands/
rm -rf /tmp/obsidian-skills
```

### Uso

Las skills aparecen como slash commands adicionales en Claude Code cuando estás en el directorio del vault.

---

## Troubleshooting

### "Template folder doesn't exist"

**Problema:** Templater no encuentra la carpeta de templates.
**Solución:**
1. Settings → Templater → Template folder location
2. Escribí `Templates` (sin barra al final, sin path relativo)
3. Verificá que la carpeta `Templates/` existe en tu vault

### "Folder not found in vault"

**Problema:** Periodic Notes o Calendar no encuentran la carpeta.
**Solución:**
1. Usá `Calendar` no `Calendar/`
2. Verificá que la carpeta existe
3. Si creaste el vault en un path con espacios, puede causar problemas — evitá espacios en el path

### Dataview muestra código raw en vez de tablas

**Problema:** Ves el texto de los queries en vez de los resultados.
**Solución:**
1. Verificá que Dataview está instalado Y activado (Settings → Community plugins)
2. Reiniciá Obsidian (Cmd+Q y volver a abrir)
3. Verificá que "Enable JavaScript Queries" está ON en Dataview settings

### Templater no procesa las variables

**Problema:** Las notas se crean con `<% tp.date.now() %>` literal.
**Solución:**
1. Settings → Templater → "Trigger Templater on new file creation" → **ON**
2. Si creaste la nota manualmente (no desde un folder template), usá: Cmd+P → "Templater: Replace templates in the active file"
3. Verificá que la nota tiene sintaxis de Templater correcta (no Mustache `{{ }}`)

### Tasks muestra attendees como tareas

**Problema:** Los nombres de attendees en meetings aparecen como tareas incompletas.
**Solución:**
- En las meeting notes, listá attendees como texto plano, NO como checkboxes
- Correcto: `- Sandy` (sin checkbox)
- Incorrecto: `- [ ] Sandy` (Tasks lo interpreta como tarea)

### Los slash commands no aparecen en Claude Code

**Problema:** Al escribir `/` en Claude Code no ves los commands.
**Solución:**
1. Verificá que estás en el directorio del vault (o un subdirectorio)
2. Verificá que `.claude/commands/` existe y tiene archivos `.md`
3. Corré `ls .claude/commands/` para verificar
4. Si usás la skill global vault-save, verificá que `~/.claude/commands/vault-save.md` existe

### MCPVault no conecta

**Problema:** Claude Code no puede leer el vault vía MCP.
**Solución:**
1. Verificá `~/.claude/settings.json`:
   ```bash
   cat ~/.claude/settings.json
   ```
2. Verificá que el path del vault es correcto y existe
3. Verificá que `npx` está disponible (`which npx`)
4. Probá manualmente: `npx -y obsidian-mcp ~/Obsidian/Work`
5. Reiniciá Claude Code después de modificar settings.json

### El Dashboard está vacío

**Esto es normal** si recién creaste el vault. El Dashboard usa queries de Dataview que buscan notas con frontmatter específico. A medida que vayas creando notas con `/meeting`, `/ticket`, etc., el Dashboard se va a ir llenando.

### Obsidian Git no hace push

**Problema:** El plugin hace commit pero no push.
**Solución:**
1. Verificá que tenés un remote configurado: `git remote -v`
2. Verificá que tenés autenticación configurada (SSH key o credential helper)
3. Settings → Obsidian Git → "Push on backup" → ON
4. Hacé un push manual para verificar: `git push`

### El template de Meeting no lista los proyectos

**Problema:** El suggester de proyectos muestra error o está vacío.
**Solución:**
1. Verificá que tenés al menos una carpeta en `01-Projects/`
2. Las carpetas deben contener subcarpetas (no estar vacías)
3. Reiniciá Obsidian

---

## Next steps

Una vez que tenés el sistema funcionando, podés extenderlo:

### Slack reader
Conectá Slack para importar hilos importantes al vault.
```bash
claude mcp add slack -- npx -y @anthropic-ai/claude-code-mcp-server --server=slack
```

### Gmail reader
Importá emails relevantes como notas.
```bash
claude mcp add gmail -- npx -y @anthropic-ai/claude-code-mcp-server --server=gmail
```

### Cron jobs con Claude
Automatizá tareas recurrentes:
```bash
# Ejemplo: daily summary automático a las 9am
claude schedule create --name "daily-summary" --cron "0 9 * * *" --prompt "/today"
```

### Templates adicionales
Creá tus propios templates en `Templates/`:
- Retrospectiva de sprint
- Weekly review
- 1:1 meeting
- Post-mortem

### Knowledge base
Usá `05-Knowledge/` como un Zettelkasten personal:
- Una idea por nota
- Títulos descriptivos
- Links bidireccionales con `[[wikilinks]]`
- Escribí en tus propias palabras

### Plugins opcionales
- **Kanban** — vista kanban para tickets
- **Excalidraw** — diagramas dentro del vault
- **Graph View** — ya viene built-in, explorá las conexiones entre notas
- **Sliding Panes** — para ver varias notas lado a lado
- **Natural Language Dates** — escribí "next Tuesday" y se convierte en fecha

---

## FAQ

**¿Puedo usar esto con otro editor además de Obsidian?**
Sí, porque todo son archivos Markdown. Pero vas a perder Dataview, Templater, y los plugins. La experiencia completa es con Obsidian.

**¿Puedo tener más de un vault?**
Sí. Podés correr el setup varias veces con distintos paths. Pero generalmente un vault para todo el trabajo es mejor.

**¿Se pueden compartir notas con el equipo?**
El vault es personal por diseño. Para compartir, usá `/notion-sync` para mandar notas a Notion. O usá un repo Git compartido (cuidado con conflictos de merge).

**¿Funciona sin internet?**
Sí, excepto los MCPs y el backup a GitHub. Obsidian y Claude Code funcionan localmente.

**¿Cuánto espacio ocupa?**
Un vault típico con 200-500 notas ocupa menos de 10MB. Es solo texto.

**¿Puedo migrar un vault existente?**
Sí. Copiá tus notas al vault generado por el setup. La estructura PARA te da carpetas claras para organizar. Usá `/inbox` para ir procesando notas de a poco.

---

*Esta guía fue creada como parte del starter kit [obsidian-second-brain](https://github.com/lea2696/obsidian-second-brain).*

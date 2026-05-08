# Obsidian Second Brain — Presentación de Onboarding

> Material para presentar el sistema al equipo.
> Cada sección es una "slide" conceptual.

---

## 1. El problema

- La información se pierde entre Slack, emails, Google Docs, Notion, y la memoria
- Las decisiones técnicas no se documentan (o se documentan y nadie las encuentra)
- Las notas de meetings quedan en un doc suelto que nadie vuelve a abrir
- No hay un lugar central para trackear qué pasa en cada proyecto
- Depender de la memoria para recordar qué se habló ayer es un riesgo

---

## 2. La solución: Obsidian + Claude Code

**Obsidian** = tu vault local de notas en Markdown. Rápido, offline, tuyo.

**Claude Code** = tu asistente que crea, organiza, y busca notas con comandos simples.

**MCPs** = conectan Claude con Granola (meetings), Notion (docs compartidos), y el vault.

El resultado: un segundo cerebro que crece con vos.

---

## 3. Qué vas a tener

- Un vault organizado con estructura PARA + Zettelkasten
- 11 slash commands para crear notas sin fricción
- 6 templates inteligentes con prompts interactivos
- Un dashboard en vivo con el estado de todo
- Backup automático a GitHub (opcional)
- Skills para guardar notas desde cualquier repo

---

## 4. Arquitectura

```
┌──────────────┐     ┌──────────────┐     ┌──────────────┐
│   Obsidian    │◄───►│  Claude Code  │◄───►│     MCPs     │
│   (Vault)     │     │  (Commands)   │     │  (Granola,   │
│               │     │               │     │   Notion)    │
└───────┬──────┘     └──────┬───────┘     └──────────────┘
        │                   │
        ▼                   ▼
   ┌─────────┐      ┌─────────────┐
   │  PARA    │      │ 11 Slash    │
   │Structure │      │ Commands    │
   │  + Zk    │      │ 6 Templates │
   └─────────┘      └─────────────┘
```

---

## 5. Qué hace `setup.sh`

El script interactivo:
1. Te pregunta tu nombre
2. Te pregunta dónde crear el vault
3. Te pregunta tus proyectos activos
4. Te pregunta tu equipo
5. Copia el vault y personaliza los archivos

**Eso es todo.** El script NO instala plugins, NO configura MCPs, NO toca Git.

---

## 6. Qué NO hace `setup.sh`

Estas cosas se hacen manualmente, siguiendo la guía:

- Instalar plugins de Obsidian (Dataview, Templater, etc.)
- Configurar MCPs (Obsidian MCP, Granola, Notion)
- Inicializar Git para backup
- Instalar la skill global `vault-save`
- Instalar kepano/obsidian-skills

**Por qué manual?** Porque cada dev tiene su propia config de Claude y Obsidian. El script personaliza el vault; vos configurás tus herramientas.

---

## 7. Estructura PARA + Zettelkasten

```
00-Inbox/          → Captura rápida (temporal, procesar en 24h)
01-Projects/       → Proyectos activos con subcarpetas
  {project}/
    meetings/      → Notas de reuniones
    prds/          → Product Requirements
    dailys/        → Daily standups
    planning/      → Planificación
    decisions/     → ADRs (Architecture Decision Records)
    tickets/       → Tickets y tareas
02-Areas/          → Responsabilidades continuas (no tienen fin)
03-Resources/      → Material de referencia, research, arquitectura
04-Archive/        → Proyectos terminados (no borrar, archivar)
05-Knowledge/      → Notas atómicas Zettelkasten (una idea = una nota)
Calendar/          → Daily notes
Templates/         → Templates de Templater
System/            → Guías y configuración del vault
```

---

## 8. Slash commands

| Command | Qué hace |
|---------|----------|
| `/today` | Crea o abre la daily note de hoy |
| `/meeting` | Crea nota de meeting (te pide proyecto) |
| `/ticket` | Crea ticket para un proyecto |
| `/capture` | Captura rápida al inbox |
| `/inbox` | Procesa notas del inbox |
| `/decision` | Registra una decisión técnica (ADR) |
| `/status` | Estado del vault y proyectos |
| `/wrapup` | Resumen de fin de día |
| `/notion-sync` | Sincronizar con Notion |
| `/init` | Crear proyecto nuevo con estructura |
| `/setup-guide` | Asistente de configuración |

**Global (desde cualquier repo):**
| `/vault-save` | Guarda notas en el vault |

---

## 9. Templates

Los templates usan Templater (plugin de Obsidian) con:
- **Prompts interactivos** — te piden título, proyecto, descripción
- **Suggesters dinámicos** — leen las carpetas de `01-Projects/` para ofrecerte opciones
- **Auto-rename** — el archivo se renombra solo con el formato correcto
- **Auto-move** — el archivo se mueve a la carpeta correcta

Templates disponibles:
- Meeting, Daily Standup, Personal Daily, Ticket, ADR, New Project

---

## 10. Dashboard

El archivo `Dashboard.md` muestra en vivo (con Dataview):
- Inbox pendiente
- Tareas abiertas y vencidas por proyecto
- Meetings recientes
- Tickets abiertos
- Decisiones recientes
- Stats del vault

Se actualiza solo. Solo necesitás el plugin Dataview.

---

## 11. Configuración de plugins (manual)

Después del setup, instalar en Obsidian:

1. **Dataview** — para el Dashboard (habilitar JS queries)
2. **Tasks** — para gestión de tareas
3. **Templater** — para los templates inteligentes
   - Template folder: `Templates`
   - Trigger on new file: ON
4. **Calendar** — vista de calendario lateral
5. **Periodic Notes** — daily notes automáticas
   - Desactivar el plugin core "Daily Notes"
6. **QuickAdd** — macros (opcional)
7. **Obsidian Git** — auto-backup cada 30 min (opcional)

Guía detallada: `System/plugin-setup-guide.md` dentro del vault.

---

## 12. Configuración de MCPs (manual)

### Obsidian MCP (recomendado)
Conecta Claude Code con tu vault:
```bash
claude mcp add obsidian -- npx -y obsidian-mcp /path/to/tu/vault
```

### Granola MCP (opcional)
Importa transcripciones de meetings:
```bash
claude mcp add granola -- npx -y @anthropic-ai/claude-code-mcp-server --server=granola
```

### Notion MCP (opcional)
Conectar desde claude.ai → Settings → Connected Apps → Notion

---

## 13. Skill global `vault-save`

Permite guardar notas en el vault desde cualquier proyecto/repo:

```bash
# Instalar
cp skills/vault-save.md ~/.claude/commands/vault-save.md
# Editar y reemplazar {{VAULT_PATH}} con la ruta del vault

# Usar (desde cualquier repo)
claude
> /vault-save
```

Casos de uso:
- Documentar un endpoint de API que descubriste mientras programás
- Guardar un learning después de debuggear algo complejo
- Capturar una idea mientras revisás código

---

## 14. Ejemplo de día completo

| Hora | Acción | Comando |
|------|--------|---------|
| 9:00 | Arrancar el día | `/today` |
| 9:15 | Daily standup | `/meeting` |
| 10:00 | Descubrimiento en código | `/vault-save` (desde otro repo) |
| 11:30 | Reunión con cliente | `/meeting` + importar Granola |
| 14:00 | Surge una idea | `/capture` |
| 16:00 | Decisión técnica | `/decision` |
| 17:30 | Cerrar el día | `/inbox` + `/wrapup` |

Resultado: 1 daily, 2 meetings, 1 ADR, 1 captura, 1 nota de arquitectura, 1 wrapup. Auto-backup a GitHub.

---

## 15. Instalación paso a paso

```bash
# 1. Clonar
git clone https://github.com/lea2696/obsidian-second-brain.git
cd obsidian-second-brain

# 2. Setup (personaliza el vault)
./setup.sh

# 3. Abrir en Obsidian
# Obsidian → "Open folder as vault" → seleccionar el vault

# 4. Instalar plugins (ver guía en System/plugin-setup-guide.md)

# 5. Configurar Obsidian MCP
claude mcp add obsidian -- npx -y obsidian-mcp ~/Obsidian/Work

# 6. Probar
cd ~/Obsidian/Work
claude
> /today
```

---

## 16. Troubleshooting

| Problema | Solución |
|----------|----------|
| Templates no se procesan | Templater: "Trigger on new file creation" → ON |
| Dashboard muestra código raw | Dataview: "Enable JavaScript Queries" → ON |
| No aparecen los slash commands | Verificá que estás en el directorio del vault |
| Suggester de proyectos vacío | Verificá que hay carpetas en `01-Projects/` |
| Calendar no muestra notas | Periodic Notes: Location = `Calendar`, Format = `YYYY-MM-DD` |
| Attendees aparecen como tareas | Usá texto plano para attendees, no checkboxes |

---

## 17. Próximos pasos

Una vez que el sistema funciona:

- **Slack MCP** — importar hilos de Slack al vault
- **Gmail MCP** — importar emails relevantes
- **Cron jobs** — daily summary automático
- **Knowledge base** — usar `05-Knowledge/` como Zettelkasten personal
- **Templates custom** — retrospectivas, 1:1s, post-mortems
- **Graph View** — explorar las conexiones entre notas

---

## Links

- Repo: `github.com/lea2696/obsidian-second-brain`
- Guía completa: `docs/guia-completa.md`
- Plugin setup: `vault/System/plugin-setup-guide.md`
- Quick Reference: `vault/Quick Reference.md`

---

*Built with Obsidian + Claude Code. Made for the team at Aerolab.*

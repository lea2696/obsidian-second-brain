# Obsidian Second Brain

> Un starter kit para montar tu segundo cerebro con Obsidian + Claude Code en 10 minutos.

```
┌──────────────┐     ┌──────────────┐     ┌──────────────┐
│   Obsidian    │◄───►│  Claude Code  │◄───►│     MCPs     │
│   (Vault)     │     │  (Commands)   │     │  (Granola,   │
│               │     │               │     │   Notion)    │
└───────┬──────┘     └──────┬───────┘     └──────────────┘
        │                   │
        ▼                   ▼
   ┌─────────┐      ┌─────────────┐
   │  PARA    │      │ 10 Slash    │
   │Structure │      │ Commands    │
   │  + Zk    │      │ 6 Templates │
   └─────────┘      └─────────────┘
```

## Quick Start

```bash
# 1. Clonar el repo
git clone https://github.com/lea2696/obsidian-second-brain.git
cd obsidian-second-brain

# 2. Correr el setup interactivo
./setup.sh

# 3. Abrir Obsidian → "Open folder as vault" → seleccionar el vault creado
#    Instalar los plugins (la guía está en System/plugin-setup-guide.md)

# 4. Probar
cd ~/Obsidian/Work  # o donde hayas creado el vault
claude
> /today
```

## What's Included

### 10 Slash Commands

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
| `/init` | Crear un nuevo proyecto con estructura completa |

### 6 Templates (Templater)

- **Meeting** — nota de reunión con project suggester dinámico
- **Daily Standup** — standup con secciones de equipo
- **Personal Daily** — reflexión diaria personal
- **Ticket** — ticket con frontmatter y status tracking
- **ADR** — Architecture Decision Record
- **New Project** — crea toda la estructura de un proyecto

### Vault Structure (PARA + Zettelkasten)

```
00-Inbox/          → Captura rápida, notas sin procesar
01-Projects/       → Proyectos activos con subcarpetas
  {project}/
    meetings/      → Notas de reuniones
    prds/          → Product Requirements
    dailys/        → Daily standups
    planning/      → Planificación
    decisions/     → ADRs
    tickets/       → Tickets y tareas
02-Areas/          → Áreas de responsabilidad continua
03-Resources/      → Material de referencia, research, arquitectura
04-Archive/        → Proyectos terminados
05-Knowledge/      → Notas atómicas Zettelkasten
Calendar/          → Daily notes
Templates/         → Templates de Templater
System/            → Guías y configuración
```

### Dashboard

Un archivo con queries de Dataview que muestra en vivo:
- Inbox pendiente
- Tareas abiertas y vencidas por proyecto
- Meetings y tickets recientes
- Decisiones (ADRs)
- Stats del vault

### Global Skill

`vault-save` — guardá notas en el vault desde cualquier proyecto o repo con `/vault-save`.

## Manual Setup

Si preferís no usar el script:

```bash
# Copiar vault al destino
cp -R vault/ ~/Obsidian/Work/

# Crear carpetas de proyecto
mkdir -p ~/Obsidian/Work/01-Projects/mi-proyecto/{meetings,prds,dailys,planning,decisions,tickets}

# Editar CLAUDE.md — reemplazar placeholders
# {{USER_NAME}}, {{PROJECTS}}, {{TEAM_MEMBERS}}

# Configurar MCPVault
# Agregar a ~/.claude/settings.json:
# "obsidian": { "command": "npx", "args": ["-y", "obsidian-mcp", "~/Obsidian/Work"] }
```

## MCPs

| MCP | Para qué | Cómo configurar |
|-----|----------|-----------------|
| **MCPVault** (obsidian-mcp) | Lee/escribe el vault desde Claude Code | `setup.sh` lo configura, o agregar a `~/.claude/settings.json` |
| **Granola** | Importa transcripciones de meetings | `claude mcp add granola -- npx -y @anthropic-ai/claude-code-mcp-server --server=granola` |
| **Notion** | Sincroniza con Notion workspace | Conectar desde Claude.ai → Settings → Connected Apps → Notion |

## Plugins

Estos plugins de Obsidian son necesarios para que el sistema funcione completo:

| Plugin | Para qué | Link |
|--------|----------|------|
| [Dataview](https://github.com/blacksmithgu/obsidian-dataview) | Queries dinámicas en el Dashboard | Community plugins |
| [Tasks](https://github.com/obsidian-tasks-group/obsidian-tasks) | Gestión avanzada de tareas | Community plugins |
| [Templater](https://github.com/SilentVoid13/Templater) | Templates con lógica | Community plugins |
| [Calendar](https://github.com/liamcain/obsidian-calendar-plugin) | Vista de calendario | Community plugins |
| [Periodic Notes](https://github.com/liamcain/obsidian-periodic-notes) | Notas periódicas automáticas | Community plugins |
| [QuickAdd](https://github.com/chhoumann/quickadd) | Macros y captura rápida | Community plugins |
| [Git](https://github.com/Vinzent03/obsidian-git) | Auto-backup a GitHub | Community plugins |

La guía completa de configuración de plugins está en `System/plugin-setup-guide.md` dentro del vault.

## Documentation

- **[Guía Completa](docs/guia-completa.md)** — Instalación, configuración, uso, troubleshooting, y más
- **System/plugin-setup-guide.md** — Paso a paso para instalar cada plugin
- **System/architecture-diagram.md** — Diagrama del sistema
- **Quick Reference.md** — Cheat sheet de comandos y convenciones

## Contributing

PRs welcome. Si tenés ideas para nuevos slash commands, templates, o mejoras al sistema:

1. Fork el repo
2. Creá un branch (`git checkout -b feature/mi-feature`)
3. Commit con mensaje descriptivo
4. Push y abrí un PR

### Ideas para contribuir
- Nuevos slash commands
- Templates para casos de uso específicos
- Mejoras al Dashboard
- Integraciones con otros MCPs
- Traducciones (el vault está en español argentino, las guías también)

## License

MIT — usalo, modificalo, compartilo.

---

Built with Obsidian + Claude Code. Made for the team at [Aerolab](https://aerolab.co).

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
   │  PARA    │      │ 11 Slash    │
   │Structure │      │ Commands    │
   │  + Zk    │      │ 6 Templates │
   └─────────┘      └─────────────┘
```

## Quick Start

```bash
# 1. Clonar el repo
git clone https://github.com/lea2696/obsidian-second-brain.git
cd obsidian-second-brain

# 2. Correr el setup interactivo (personaliza el vault)
./setup.sh

# 3. Abrir Obsidian → "Open folder as vault" → seleccionar el vault creado
#    Instalar los plugins (guía: System/plugin-setup-guide.md)

# 4. Configurar Obsidian MCP
claude mcp add obsidian -- npx -y obsidian-mcp ~/Obsidian/Work

# 5. Probar
cd ~/Obsidian/Work  # o donde hayas creado el vault
claude
> /today
```

## What does `setup.sh` do?

El script solo personaliza el vault local:
- Pregunta tu nombre, proyectos activos, y team members
- Copia `vault/` al destino elegido
- Crea la estructura de carpetas por proyecto
- Reemplaza placeholders en CLAUDE.md y templates

**No** configura MCPs, plugins, Git, ni instala skills globales. Eso se hace manualmente.

## What's Included

### 11 Slash Commands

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
| `/setup-guide` | Asistente de onboarding y configuración |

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
# {{USER_NAME}} y llenar los bloques MANAGED PROJECTS / MANAGED TEAM
```

## Configuración Manual (post-setup)

Estas tareas se hacen después de correr `setup.sh`, siguiendo la guía:

### Plugins de Obsidian

| Plugin | Para qué | Requerido |
|--------|----------|-----------|
| [Dataview](https://github.com/blacksmithgu/obsidian-dataview) | Queries dinámicas en el Dashboard | Si |
| [Tasks](https://github.com/obsidian-tasks-group/obsidian-tasks) | Gestión avanzada de tareas | Si |
| [Templater](https://github.com/SilentVoid13/Templater) | Templates con lógica | Si |
| [Calendar](https://github.com/liamcain/obsidian-calendar-plugin) | Vista de calendario | Si |
| [Periodic Notes](https://github.com/liamcain/obsidian-periodic-notes) | Notas periódicas automáticas | Si |
| [QuickAdd](https://github.com/chhoumann/quickadd) | Macros y captura rápida | Opcional |
| [Git](https://github.com/Vinzent03/obsidian-git) | Auto-backup a GitHub | Opcional |

### MCPs

| MCP | Para qué | Cómo configurar |
|-----|----------|-----------------|
| **Obsidian MCP** | Lee/escribe el vault desde Claude Code | `claude mcp add obsidian -- npx -y obsidian-mcp /path/to/vault` |
| **Granola** | Importa transcripciones de meetings | `claude mcp add granola -- npx -y @anthropic-ai/claude-code-mcp-server --server=granola` |
| **Notion** | Sincroniza con Notion workspace | Conectar desde claude.ai → Settings → Connected Apps → Notion |

### Skill global vault-save

```bash
# Copiar desde el repo del starter kit
cp skills/vault-save.md ~/.claude/commands/vault-save.md
# Editar y reemplazar {{VAULT_PATH}} con la ruta real del vault
```

### Git backup

```bash
cd ~/Obsidian/Work
git init && git add -A && git commit -m "Initial vault"
gh repo create my-vault --private --source=. --push
# Después configurar el plugin Obsidian Git para auto-commit cada 30 min
```

### kepano/obsidian-skills (opcional)

```bash
git clone https://github.com/kepano/obsidian-skills.git /tmp/obsidian-skills
cp /tmp/obsidian-skills/commands/*.md ~/Obsidian/Work/.claude/commands/
rm -rf /tmp/obsidian-skills
```

La guía completa de configuración está en `System/plugin-setup-guide.md` dentro del vault.
También podés correr `/setup-guide` en Claude Code para un asistente interactivo.

## Documentation

- **[Guía Completa](docs/guia-completa.md)** — Instalación, configuración, uso, troubleshooting, y más
- **[Presentación de Onboarding](docs/presentacion-onboarding.md)** — Material para presentar al equipo
- **System/plugin-setup-guide.md** — Paso a paso para instalar cada plugin
- **System/architecture-diagram.md** — Diagrama del sistema
- **Quick Reference.md** — Cheat sheet de comandos y convenciones

## Contributing

PRs welcome. Si tenés ideas para nuevos slash commands, templates, o mejoras al sistema:

1. Fork el repo
2. Creá un branch (`git checkout -b feature/mi-feature`)
3. Corré `bash scripts/smoke-test.sh` para validar
4. Push y abrí un PR

## License

MIT — usalo, modificalo, compartilo.

---

Built with Obsidian + Claude Code. Made for the team at [Aerolab](https://aerolab.co).

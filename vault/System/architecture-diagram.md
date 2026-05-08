---
type: system
tags: [system, architecture]
---

# Architecture Diagram

## System Overview

```
┌─────────────────────────────────────────────────────────────────────┐
│                        YOUR WORKFLOW                                │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌──────────────┐     ┌──────────────┐     ┌──────────────┐       │
│  │   Obsidian    │     │  Claude Code  │     │Claude Desktop│       │
│  │   (Vault)     │◄───►│  (Terminal)   │     │   (App)      │       │
│  └──────┬───────┘     └──────┬───────┘     └──────┬───────┘       │
│         │                    │                     │                │
│         │              ┌─────┴──────┐              │                │
│         │              │ Slash Cmds  │              │                │
│         │              │ /today      │              │                │
│         │              │ /meeting    │              │                │
│         │              │ /ticket     │              │                │
│         │              │ /capture    │              │                │
│         │              │ /inbox      │              │                │
│         │              │ /decision   │              │                │
│         │              │ /status     │              │                │
│         │              │ /wrapup     │              │                │
│         │              │ /init       │              │                │
│         │              └─────────────┘              │                │
│         │                                           │                │
├─────────┴───────────────────────────────────────────┴────────────────┤
│                         MCP SERVERS                                  │
├──────────────────────────────────────────────────────────────────────┤
│                                                                      │
│  ┌──────────────┐     ┌──────────────┐     ┌──────────────┐        │
│  │  MCPVault     │     │   Granola    │     │   Notion     │        │
│  │  (obsidian-   │     │   MCP        │     │   MCP        │        │
│  │   mcp)        │     │              │     │              │        │
│  └──────┬───────┘     └──────┬───────┘     └──────┬───────┘        │
│         │                    │                     │                 │
│         ▼                    ▼                     ▼                 │
│  ┌──────────────┐     ┌──────────────┐     ┌──────────────┐        │
│  │ Vault Files   │     │  Granola.ai  │     │  Notion.so   │        │
│  │ (local disk)  │     │  (meetings)  │     │  (workspace) │        │
│  └──────────────┘     └──────────────┘     └──────────────┘        │
│                                                                      │
├──────────────────────────────────────────────────────────────────────┤
│                         PLUGINS                                      │
├──────────────────────────────────────────────────────────────────────┤
│                                                                      │
│  Dataview    → Queries dinámicas en el Dashboard                     │
│  Tasks       → Gestión de tareas con fechas y prioridades            │
│  Templater   → Templates con lógica (prompts, suggesters)            │
│  Calendar    → Vista de calendario para daily notes                  │
│  Periodic    → Creación automática de notas periódicas               │
│  QuickAdd    → Macros y captura rápida                               │
│  Git         → Auto-backup a GitHub cada 30 min                      │
│                                                                      │
├──────────────────────────────────────────────────────────────────────┤
│                         VAULT STRUCTURE (PARA)                       │
├──────────────────────────────────────────────────────────────────────┤
│                                                                      │
│  00-Inbox/        → Captura rápida                                   │
│  01-Projects/     → Proyectos activos                                │
│    └─ {project}/                                                     │
│       ├─ meetings/     prds/      dailys/                            │
│       ├─ planning/     decisions/ tickets/                           │
│       └─ _overview.md                                                │
│  02-Areas/        → Responsabilidades continuas                      │
│  03-Resources/    → Material de referencia                           │
│  04-Archive/      → Proyectos terminados                             │
│  05-Knowledge/    → Zettelkasten (notas atómicas)                    │
│  Calendar/        → Daily notes                                      │
│  Templates/       → Templates de Templater                           │
│                                                                      │
├──────────────────────────────────────────────────────────────────────┤
│                         GLOBAL SKILLS                                │
├──────────────────────────────────────────────────────────────────────┤
│                                                                      │
│  ~/.claude/commands/vault-save.md                                    │
│    → Guardar notas en el vault desde cualquier proyecto              │
│    → Disponible globalmente como /vault-save                         │
│                                                                      │
└──────────────────────────────────────────────────────────────────────┘
```

## Data Flow

```
Input Sources                  Processing              Storage
─────────────                  ──────────              ───────

Meetings (Granola) ──────┐
                         │
Daily standup ───────────┤
                         ├──→ Claude Code ──→ Obsidian Vault
Code insights ───────────┤    (slash cmds)   (PARA structure)
                         │         │
Ideas/captures ──────────┤         │
                         │         ▼
Notion pages ────────────┘    Auto-backup ──→ GitHub (private)
                               (Git plugin)
```

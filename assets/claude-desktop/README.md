# Claude Desktop — Skills para Obsidian Second Brain

Skills para gestionar tu vault de Obsidian desde Claude Desktop.

## Prerrequisito: Configurar el MCP de Obsidian

Editá el archivo de configuración de Claude Desktop:

```bash
# macOS — abrir el archivo de configuración
open ~/Library/Application\ Support/Claude/claude_desktop_config.json
```

Si no existe, crealo. Agregá:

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

Reemplazá `/path/to/tu/vault` con la ruta real de tu vault.

**Reiniciá Claude Desktop** después de guardar.

**Verificar:** En Claude Desktop, click en **+** en el input → deberías ver "obsidian" listado.

## Instalación de Skills

### Opción A: Skill all-in-one (recomendado)

Una sola skill que cubre todo:

1. Comprimí la carpeta `obsidian-all-in-one/` como ZIP:
   ```bash
   cd assets/claude-desktop
   zip -r obsidian-second-brain.zip obsidian-all-in-one/
   ```
2. En Claude Desktop: **Customize** → **Skills** → **+** → **Upload a skill**
3. Subí `obsidian-second-brain.zip`
4. Listo — Claude Desktop ahora entiende tu vault

### Opción B: Skills individuales

Si preferís instalar solo algunas funciones:

| Carpeta | Qué hace | Triggers |
|---------|----------|----------|
| `obsidian-daily/` | Daily note | "daily", "today", "start my day" |
| `obsidian-meeting/` | Meeting notes | "meeting", "call", "sync" |
| `obsidian-capture/` | Captura rápida | "capture", "save this", "note this" |
| `obsidian-ticket/` | Crear ticket | "ticket", "task", "bug" |
| `obsidian-inbox/` | Procesar inbox | "process inbox", "organize" |
| `obsidian-decision/` | ADR | "decision", "ADR", "we decided" |
| `obsidian-status/` | Estado del vault | "status", "what's pending" |
| `obsidian-wrapup/` | Fin de día | "wrap up", "EOD", "end of day" |
| `obsidian-vault-save/` | Guardar al vault | "save to vault", "document this" |

Para cada una:
```bash
cd assets/claude-desktop
zip -r nombre-skill.zip nombre-carpeta/
# Subir el .zip en Claude Desktop → Customize → Skills → + → Upload
```

## Uso

Una vez instaladas, simplemente hablale a Claude Desktop de forma natural:

- "Creame la daily note de hoy"
- "Tomá nota de la reunión sobre el proyecto X"
- "Capturá esta idea: podríamos usar WebSockets en vez de polling"
- "Creá un ticket para arreglar el bug de auth"
- "Mostrá el estado del vault"
- "Registrá esta decisión: vamos a usar PostgreSQL en vez de MongoDB"
- "Hacé el resumen del día"

Claude detecta automáticamente qué skill usar basándose en lo que le pedís.

## Diferencia con Claude Code

| Aspecto | Claude Code | Claude Desktop |
|---------|-------------|----------------|
| Activación | Slash commands (`/today`) | Lenguaje natural |
| Acceso al vault | Filesystem directo | Via MCP |
| Skills | `.claude/commands/*.md` | Skills (ZIP con Skill.md) |
| Mejor para | Crear/organizar notas rápido | Conversaciones largas, análisis |

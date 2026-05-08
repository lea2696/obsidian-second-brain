#!/usr/bin/env bash
set -euo pipefail

# ============================================================================
# Obsidian Second Brain — Setup Script
# https://github.com/lea2696/obsidian-second-brain
#
# Interactive setup that creates a fully configured Obsidian vault with
# PARA structure, Claude Code slash commands, Templater templates, and MCPs.
# ============================================================================

# --- Colors & helpers -------------------------------------------------------
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m' # No Color

info()    { printf "${BLUE}ℹ${NC}  %s\n" "$1"; }
success() { printf "${GREEN}✅${NC} %s\n" "$1"; }
warn()    { printf "${YELLOW}⚠️${NC}  %s\n" "$1"; }
error()   { printf "${RED}❌${NC} %s\n" "$1"; }
header()  { printf "\n${BOLD}${CYAN}── %s ──${NC}\n\n" "$1"; }

# --- Locate repo root (where this script lives) ----------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VAULT_SRC="${SCRIPT_DIR}/vault"

if [[ ! -d "$VAULT_SRC" ]]; then
  error "No vault/ directory found next to setup.sh. Did you clone the full repo?"
  exit 1
fi

# ============================================================================
# Banner
# ============================================================================
printf "\n"
printf "${BOLD}${CYAN}"
cat << 'BANNER'
   ___  _         _     _ _               ____                          _
  / _ \| |__  ___(_) __| (_) __ _ _ __   / ___|  ___  ___ ___  _ __   __| |
 | | | | '_ \/ __| |/ _` | |/ _` | '_ \  \___ \ / _ \/ __/ _ \| '_ \ / _` |
 | |_| | |_) \__ \ | (_| | | (_| | | | |  ___) |  __/ (_| (_) | | | | (_| |
  \___/|_.__/|___/_|\__,_|_|\__,_|_| |_| |____/ \___|\___\___/|_| |_|\__,_|
                                    Brain
BANNER
printf "${NC}\n"
printf "  ${BOLD}Starter Kit para tu segundo cerebro con Obsidian + Claude Code${NC}\n\n"

# ============================================================================
# Step 1: User name
# ============================================================================
header "Paso 1/12 — Tu nombre"
read -rp "¿Cómo te llamás? " USER_NAME

if [[ -z "$USER_NAME" ]]; then
  error "El nombre no puede estar vacío."
  exit 1
fi
success "Hola, ${USER_NAME}!"

# ============================================================================
# Step 2: Vault destination
# ============================================================================
header "Paso 2/12 — Ubicación del vault"
DEFAULT_VAULT_PATH="$HOME/Obsidian/Work"
read -rp "¿Dónde querés crear el vault? [${DEFAULT_VAULT_PATH}] " VAULT_PATH
VAULT_PATH="${VAULT_PATH:-$DEFAULT_VAULT_PATH}"

# Expand ~ to $HOME
VAULT_PATH="${VAULT_PATH/#\~/$HOME}"

# Resolve to absolute path
VAULT_PATH="$(cd "$(dirname "$VAULT_PATH")" 2>/dev/null && pwd)/$(basename "$VAULT_PATH")" 2>/dev/null || VAULT_PATH="$VAULT_PATH"

if [[ -d "$VAULT_PATH" ]]; then
  warn "El directorio ${VAULT_PATH} ya existe."
  read -rp "¿Querés sobreescribir los archivos? Los existentes se mantienen. [y/N] " OVERWRITE
  if [[ ! "$OVERWRITE" =~ ^[yYsS]$ ]]; then
    info "Setup cancelado. Podés correrlo de nuevo con otro path."
    exit 0
  fi
fi

info "El vault se creará en: ${VAULT_PATH}"

# ============================================================================
# Step 3: Active projects
# ============================================================================
header "Paso 3/12 — Proyectos activos"
printf "Ingresá los nombres de tus proyectos activos separados por coma.\n"
printf "Ejemplo: ${CYAN}endeavor, meli, reader-copilot${NC}\n\n"
read -rp "Proyectos: " PROJECTS_RAW

# Parse and validate projects
IFS=',' read -ra PROJECTS_ARRAY <<< "$PROJECTS_RAW"
PROJECTS=()
for proj in "${PROJECTS_ARRAY[@]}"; do
  # Trim whitespace
  proj="$(echo "$proj" | xargs)"
  # Skip empty
  [[ -z "$proj" ]] && continue
  # Validate: only allow alphanumeric, hyphens, underscores
  if [[ ! "$proj" =~ ^[a-zA-Z0-9_-]+$ ]]; then
    error "Nombre de proyecto inválido: '${proj}'. Solo se permiten letras, números, guiones y guiones bajos."
    exit 1
  fi
  PROJECTS+=("$proj")
done

if [[ ${#PROJECTS[@]} -eq 0 ]]; then
  warn "No ingresaste proyectos. Podés crear proyectos después con /init."
fi

if [[ ${#PROJECTS[@]} -gt 0 ]]; then
  success "Proyectos: ${PROJECTS[*]}"
fi

# ============================================================================
# Step 4: Team members
# ============================================================================
header "Paso 4/12 — Team members"
printf "Ingresá los nombres de tu equipo separados por coma (opcional).\n"
printf "Ejemplo: ${CYAN}Sandy, Helen, Carla, Mauricio${NC}\n\n"
read -rp "Team members (Enter para saltar): " TEAM_RAW

TEAM_MEMBERS=()
if [[ -n "$TEAM_RAW" ]]; then
  IFS=',' read -ra TEAM_ARRAY <<< "$TEAM_RAW"
  for member in "${TEAM_ARRAY[@]}"; do
    member="$(echo "$member" | xargs)"
    [[ -n "$member" ]] && TEAM_MEMBERS+=("$member")
  done
  success "Team: ${TEAM_MEMBERS[*]}"
else
  info "Sin team members. Podés agregarlos después en los templates."
fi

# ============================================================================
# Step 5: Copy vault to destination
# ============================================================================
header "Paso 5/12 — Copiando vault"
mkdir -p "$VAULT_PATH"
cp -Rn "$VAULT_SRC"/ "$VAULT_PATH"/ 2>/dev/null || cp -R "$VAULT_SRC"/ "$VAULT_PATH"/
success "Vault copiado a ${VAULT_PATH}"

# ============================================================================
# Step 6: Remove .git from destination (avoid Obsidian Git conflicts)
# ============================================================================
header "Paso 6/12 — Limpiando Git del destino"
if [[ -d "${VAULT_PATH}/.git" ]]; then
  rm -rf "${VAULT_PATH}/.git"
  success "Directorio .git eliminado del vault destino."
else
  info "No había .git en el destino — todo limpio."
fi

# ============================================================================
# Step 7: Create project folder structures
# ============================================================================
header "Paso 7/12 — Creando estructura de proyectos"

PROJECT_SUBDIRS=("meetings" "prds" "dailys" "planning" "decisions" "tickets")

for proj in "${PROJECTS[@]}"; do
  proj_path="${VAULT_PATH}/01-Projects/${proj}"
  for subdir in "${PROJECT_SUBDIRS[@]}"; do
    mkdir -p "${proj_path}/${subdir}"
    # Create README.md in each subdirectory if it doesn't exist
    readme="${proj_path}/${subdir}/README.md"
    if [[ ! -f "$readme" ]]; then
      cat > "$readme" << SUBEOF
# ${proj} — ${subdir}

Carpeta para ${subdir} del proyecto ${proj}.
SUBEOF
    fi
  done

  # Create project overview
  overview="${proj_path}/_overview.md"
  if [[ ! -f "$overview" ]]; then
    cat > "$overview" << OVEOF
---
type: project
project: ${proj}
status: active
created: $(date +%Y-%m-%d)
---

# ${proj}

## Description
<!-- Agregá una descripción del proyecto -->

## Links
- PRD:
- Repo:
- Staging:
- Production:

## Team
<!-- Quiénes trabajan en este proyecto -->

## Key Decisions
<!-- Decisiones importantes tomadas -->
OVEOF
  fi

  success "Proyecto creado: ${proj}"
done

if [[ ${#PROJECTS[@]} -eq 0 ]]; then
  info "No se crearon proyectos. Usá /init para crear uno después."
fi

# ============================================================================
# Step 8: Replace placeholders in CLAUDE.md
# ============================================================================
header "Paso 8/12 — Configurando CLAUDE.md"

CLAUDE_MD="${VAULT_PATH}/.claude/CLAUDE.md"

if [[ -f "$CLAUDE_MD" ]]; then
  # Replace USER_NAME
  sed -i '' "s/{{USER_NAME}}/${USER_NAME}/g" "$CLAUDE_MD"

  # Build projects list for CLAUDE.md
  PROJECTS_LIST=""
  for proj in "${PROJECTS[@]}"; do
    PROJECTS_LIST="${PROJECTS_LIST}- **${proj}** — \`01-Projects/${proj}/\`\n"
  done
  if [[ -z "$PROJECTS_LIST" ]]; then
    PROJECTS_LIST="- No hay proyectos configurados. Usá /init para crear uno.\n"
  fi

  # Use awk for multiline replacement of {{PROJECTS}}
  awk -v replacement="$PROJECTS_LIST" '{gsub(/\{\{PROJECTS\}\}/, replacement); print}' "$CLAUDE_MD" > "${CLAUDE_MD}.tmp"
  mv "${CLAUDE_MD}.tmp" "$CLAUDE_MD"

  # Build team members list
  TEAM_LIST=""
  for member in "${TEAM_MEMBERS[@]}"; do
    TEAM_LIST="${TEAM_LIST}- ${member}\n"
  done
  if [[ -z "$TEAM_LIST" ]]; then
    TEAM_LIST="- (no team members configurados)\n"
  fi

  awk -v replacement="$TEAM_LIST" '{gsub(/\{\{TEAM_MEMBERS\}\}/, replacement); print}' "$CLAUDE_MD" > "${CLAUDE_MD}.tmp"
  mv "${CLAUDE_MD}.tmp" "$CLAUDE_MD"

  success "CLAUDE.md configurado para ${USER_NAME}."
else
  warn "No se encontró CLAUDE.md — lo podés configurar manualmente."
fi

# ============================================================================
# Step 9: Replace placeholders in templates
# ============================================================================
header "Paso 9/12 — Configurando templates"

# Format team members for templates (as Templater suggester array)
TEAM_SUGGESTER=""
for member in "${TEAM_MEMBERS[@]}"; do
  if [[ -n "$TEAM_SUGGESTER" ]]; then
    TEAM_SUGGESTER="${TEAM_SUGGESTER}, \"${member}\""
  else
    TEAM_SUGGESTER="\"${member}\""
  fi
done

# Replace in Meeting.md
MEETING_TPL="${VAULT_PATH}/Templates/Meeting.md"
if [[ -f "$MEETING_TPL" ]]; then
  if [[ -n "$TEAM_SUGGESTER" ]]; then
    sed -i '' "s/{{TEAM_MEMBERS}}/${TEAM_SUGGESTER}/g" "$MEETING_TPL"
  else
    sed -i '' 's/{{TEAM_MEMBERS}}/"(add team members)"/g' "$MEETING_TPL"
  fi
  success "Template Meeting.md configurado."
fi

# Replace in Daily_Standup.md
STANDUP_TPL="${VAULT_PATH}/Templates/Daily_Standup.md"
if [[ -f "$STANDUP_TPL" ]]; then
  if [[ -n "$TEAM_SUGGESTER" ]]; then
    sed -i '' "s/{{TEAM_MEMBERS}}/${TEAM_SUGGESTER}/g" "$STANDUP_TPL"
  else
    sed -i '' 's/{{TEAM_MEMBERS}}/"(add team members)"/g' "$STANDUP_TPL"
  fi
  success "Template Daily_Standup.md configurado."
fi

# ============================================================================
# Step 10: Configure MCPs
# ============================================================================
header "Paso 10/12 — Configurando MCPs"

MCPS_CONFIGURED=()
CLAUDE_SETTINGS="$HOME/.claude/settings.json"

# Ensure ~/.claude/ exists
mkdir -p "$HOME/.claude"

# Ensure settings.json exists with valid JSON
if [[ ! -f "$CLAUDE_SETTINGS" ]]; then
  echo '{}' > "$CLAUDE_SETTINGS"
  info "Creado ~/.claude/settings.json"
fi

# --- MCPVault (Obsidian MCP) ---
printf "\n${BOLD}MCPVault (Obsidian MCP)${NC} — Conecta Claude Code con tu vault.\n"
printf "Esto es ${BOLD}necesario${NC} para que los slash commands funcionen con el vault.\n\n"
read -rp "¿Configurar MCPVault? [Y/n] " SETUP_MCPVAULT
SETUP_MCPVAULT="${SETUP_MCPVAULT:-Y}"

if [[ "$SETUP_MCPVAULT" =~ ^[yYsS]$ ]]; then
  # Check if npx is available
  if command -v npx &>/dev/null; then
    # Check if obsidian MCP is already configured
    if grep -q "obsidian" "$CLAUDE_SETTINGS" 2>/dev/null; then
      warn "MCPVault ya parece estar configurado en settings.json"
    else
      # Use a temp file to safely modify JSON
      # We add the MCP server config using a simple approach
      python3 -c "
import json, sys
settings_path = '$CLAUDE_SETTINGS'
vault_path = '$VAULT_PATH'
with open(settings_path, 'r') as f:
    settings = json.load(f)
if 'mcpServers' not in settings:
    settings['mcpServers'] = {}
settings['mcpServers']['obsidian'] = {
    'command': 'npx',
    'args': ['-y', 'obsidian-mcp', vault_path]
}
with open(settings_path, 'w') as f:
    json.dump(settings, f, indent=2)
" 2>/dev/null

      if [[ $? -eq 0 ]]; then
        success "MCPVault configurado en ~/.claude/settings.json"
        MCPS_CONFIGURED+=("MCPVault")
      else
        warn "No se pudo configurar automáticamente. Agregá manualmente a ~/.claude/settings.json:"
        printf '  "obsidian": { "command": "npx", "args": ["-y", "obsidian-mcp", "%s"] }\n' "$VAULT_PATH"
      fi
    fi
  else
    warn "npx no encontrado. Instalá Node.js y después configurá MCPVault manualmente."
  fi
fi

# --- Granola MCP ---
printf "\n${BOLD}Granola MCP${NC} — Importa transcripciones de meetings automáticamente.\n"
printf "Requiere Granola instalado (https://granola.ai).\n\n"
read -rp "¿Configurar Granola MCP? [y/N] " SETUP_GRANOLA
SETUP_GRANOLA="${SETUP_GRANOLA:-N}"

if [[ "$SETUP_GRANOLA" =~ ^[yYsS]$ ]]; then
  if grep -q "granola" "$CLAUDE_SETTINGS" 2>/dev/null; then
    warn "Granola MCP ya parece estar configurado."
  else
    python3 -c "
import json
settings_path = '$CLAUDE_SETTINGS'
with open(settings_path, 'r') as f:
    settings = json.load(f)
if 'mcpServers' not in settings:
    settings['mcpServers'] = {}
settings['mcpServers']['granola'] = {
    'command': 'npx',
    'args': ['-y', '@anthropic-ai/claude-code-mcp-server', '--server=granola']
}
with open(settings_path, 'w') as f:
    json.dump(settings, f, indent=2)
" 2>/dev/null

    if [[ $? -eq 0 ]]; then
      success "Granola MCP configurado."
      MCPS_CONFIGURED+=("Granola")
    else
      warn "No se pudo configurar automáticamente."
    fi
  fi
fi

# --- Notion MCP ---
printf "\n${BOLD}Notion MCP${NC} — Sincroniza notas entre Obsidian y Notion.\n"
printf "Se configura desde Claude.ai (Settings > Connected Apps > Notion).\n\n"
read -rp "¿Querés que te muestre cómo configurar Notion MCP? [y/N] " SHOW_NOTION
SHOW_NOTION="${SHOW_NOTION:-N}"

if [[ "$SHOW_NOTION" =~ ^[yYsS]$ ]]; then
  printf "\n${CYAN}Para configurar Notion MCP:${NC}\n"
  printf "  1. Abrí https://claude.ai/settings\n"
  printf "  2. Andá a 'Connected Apps' > 'Notion'\n"
  printf "  3. Autorizá el acceso a tu workspace\n"
  printf "  4. En Claude Code, el MCP estará disponible automáticamente\n\n"
  MCPS_CONFIGURED+=("Notion (manual)")
fi

# ============================================================================
# Step 11: Kepano obsidian-skills (optional)
# ============================================================================
header "Paso 11/12 — Obsidian Skills (kepano)"

printf "kepano/obsidian-skills incluye skills adicionales para usar Obsidian con Claude.\n"
printf "Se copian a ${CYAN}.claude/commands/${NC} dentro de tu vault.\n\n"
read -rp "¿Instalar obsidian-skills? [y/N] " INSTALL_KEPANO
INSTALL_KEPANO="${INSTALL_KEPANO:-N}"

if [[ "$INSTALL_KEPANO" =~ ^[yYsS]$ ]]; then
  if command -v git &>/dev/null; then
    TEMP_DIR=$(mktemp -d)
    if git clone --depth 1 https://github.com/kepano/obsidian-skills.git "$TEMP_DIR" 2>/dev/null; then
      # Copy .md files from commands/ if they exist
      if [[ -d "${TEMP_DIR}/commands" ]]; then
        cp "${TEMP_DIR}"/commands/*.md "${VAULT_PATH}/.claude/commands/" 2>/dev/null || true
        success "obsidian-skills instalados."
      elif [[ -d "${TEMP_DIR}/skills" ]]; then
        cp "${TEMP_DIR}"/skills/*.md "${VAULT_PATH}/.claude/commands/" 2>/dev/null || true
        success "obsidian-skills instalados."
      else
        # Copy any .md files from root that look like commands
        find "$TEMP_DIR" -maxdepth 2 -name "*.md" -not -name "README.md" -not -name "LICENSE.md" \
          -exec cp {} "${VAULT_PATH}/.claude/commands/" \; 2>/dev/null || true
        success "obsidian-skills instalados (archivos copiados desde raíz del repo)."
      fi
      rm -rf "$TEMP_DIR"
    else
      warn "No se pudo clonar obsidian-skills. Verificá tu conexión a internet."
      rm -rf "$TEMP_DIR"
    fi
  else
    warn "Git no encontrado. Instalá git y después cloná manualmente:"
    printf "  git clone https://github.com/kepano/obsidian-skills.git\n"
  fi
fi

# ============================================================================
# Step 12: Global vault-save skill
# ============================================================================
header "Paso 12/12 — Skill global vault-save"

printf "La skill ${CYAN}vault-save${NC} te permite guardar notas en tu vault desde cualquier proyecto.\n"
printf "Se instala en ${CYAN}~/.claude/commands/vault-save.md${NC}\n\n"
read -rp "¿Instalar vault-save global? [Y/n] " INSTALL_VAULTSAVE
INSTALL_VAULTSAVE="${INSTALL_VAULTSAVE:-Y}"

if [[ "$INSTALL_VAULTSAVE" =~ ^[yYsS]$ ]]; then
  mkdir -p "$HOME/.claude/commands"
  SKILL_SRC="${SCRIPT_DIR}/skills/vault-save.md"
  if [[ -f "$SKILL_SRC" ]]; then
    # Replace vault path placeholder in the skill
    sed "s|{{VAULT_PATH}}|${VAULT_PATH}|g" "$SKILL_SRC" > "$HOME/.claude/commands/vault-save.md"
    success "Skill vault-save instalada en ~/.claude/commands/vault-save.md"
  else
    warn "No se encontró skills/vault-save.md en el repo."
  fi
fi

# ============================================================================
# Git setup for vault (optional)
# ============================================================================
printf "\n"
read -rp "¿Querés inicializar Git en el vault para auto-backup? [Y/n] " SETUP_GIT
SETUP_GIT="${SETUP_GIT:-Y}"

if [[ "$SETUP_GIT" =~ ^[yYsS]$ ]]; then
  cd "$VAULT_PATH"

  # Create .gitignore for the vault
  cat > "${VAULT_PATH}/.gitignore" << 'GITEOF'
.obsidian/workspace.json
.obsidian/workspace-mobile.json
.obsidian/plugins/recent-files-obsidian/data.json
.trash/
.DS_Store
GITEOF

  if [[ ! -d "${VAULT_PATH}/.git" ]]; then
    git init "$VAULT_PATH" >/dev/null 2>&1
    cd "$VAULT_PATH" && git add -A && git commit -m "Initial vault setup" >/dev/null 2>&1
    success "Git inicializado en el vault."
  else
    info "Git ya estaba inicializado."
  fi

  printf "\nPara conectar con GitHub:\n"
  printf "  ${CYAN}cd ${VAULT_PATH}${NC}\n"
  printf "  ${CYAN}gh repo create my-vault --private --source=. --push${NC}\n"
  printf "\nDespués configurá Obsidian Git plugin para auto-commit cada 30 min.\n"
fi

# ============================================================================
# Summary
# ============================================================================
printf "\n"
printf "${BOLD}${GREEN}════════════════════════════════════════════════════════════════${NC}\n"
printf "${BOLD}${GREEN}  Setup completado!${NC}\n"
printf "${BOLD}${GREEN}════════════════════════════════════════════════════════════════${NC}\n\n"

success "Vault creado en ${VAULT_PATH}"

if [[ ${#PROJECTS[@]} -gt 0 ]]; then
  printf "${GREEN}📁${NC} Proyectos: "
  printf "%s" "${PROJECTS[0]}"
  for proj in "${PROJECTS[@]:1}"; do
    printf ", %s" "$proj"
  done
  printf "\n"
fi

if [[ ${#TEAM_MEMBERS[@]} -gt 0 ]]; then
  printf "${GREEN}👥${NC} Team: "
  printf "%s" "${TEAM_MEMBERS[0]}"
  for member in "${TEAM_MEMBERS[@]:1}"; do
    printf ", %s" "$member"
  done
  printf "\n"
fi

if [[ ${#MCPS_CONFIGURED[@]} -gt 0 ]]; then
  printf "${GREEN}🔧${NC} MCPs configurados: "
  printf "%s" "${MCPS_CONFIGURED[0]}"
  for mcp in "${MCPS_CONFIGURED[@]:1}"; do
    printf ", %s" "$mcp"
  done
  printf "\n"
fi

printf "\n${BOLD}Siguiente paso:${NC}\n"
printf "  1. Abrí Obsidian\n"
printf "  2. 'Open folder as vault' → ${CYAN}${VAULT_PATH}${NC}\n"
printf "  3. Instalá los plugins (guía en el vault)\n"
printf "  4. Abrí una terminal en el vault y probá: ${CYAN}claude${NC} → ${CYAN}/today${NC}\n"
printf "\n"
printf "  📖 Guía completa: ${CYAN}${VAULT_PATH}/System/guia-obsidian-second-brain.md${NC}\n"
printf "  📋 Plugin setup:  ${CYAN}${VAULT_PATH}/System/plugin-setup-guide.md${NC}\n"
printf "\n"

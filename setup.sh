#!/usr/bin/env bash
set -euo pipefail

# ============================================================================
# Obsidian Second Brain — Setup Script
# https://github.com/lea2696/obsidian-second-brain
#
# Personaliza y copia el vault base a la ubicación elegida.
# NO configura MCPs, plugins, Git, ni instala skills globales.
# Esas tareas se hacen manualmente siguiendo la guía.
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

# --- Escape helper for safe sed replacements --------------------------------
# Escapes characters that are special in sed replacement strings: \ / & newline
sed_escape() {
  printf '%s' "$1" | sed -e 's/[\/&\\]/\\&/g'
}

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
header "Paso 1/4 — Tu nombre"
read -rp "¿Cómo te llamás? " USER_NAME

if [[ -z "$USER_NAME" ]]; then
  error "El nombre no puede estar vacío."
  exit 1
fi
success "Hola, ${USER_NAME}!"

# ============================================================================
# Step 2: Vault destination
# ============================================================================
header "Paso 2/4 — Ubicación del vault"
DEFAULT_VAULT_PATH="$HOME/Obsidian/Work"
read -rp "¿Dónde querés crear el vault? [${DEFAULT_VAULT_PATH}] " VAULT_PATH
VAULT_PATH="${VAULT_PATH:-$DEFAULT_VAULT_PATH}"

# Expand ~ to $HOME
VAULT_PATH="${VAULT_PATH/#\~/$HOME}"

# Resolve to absolute path if parent exists
if parent_dir="$(cd "$(dirname "$VAULT_PATH")" 2>/dev/null && pwd)"; then
  VAULT_PATH="${parent_dir}/$(basename "$VAULT_PATH")"
fi

if [[ -d "$VAULT_PATH" ]]; then
  warn "El directorio ${VAULT_PATH} ya existe."
  read -rp "¿Querés continuar? Los archivos existentes se mantienen, los del starter kit se actualizan. [y/N] " OVERWRITE
  if [[ ! "$OVERWRITE" =~ ^[yYsS]$ ]]; then
    info "Setup cancelado. Podés correrlo de nuevo con otro path."
    exit 0
  fi
fi

info "El vault se creará en: ${VAULT_PATH}"

# ============================================================================
# Step 3: Active projects
# ============================================================================
header "Paso 3/4 — Proyectos activos"
printf "Ingresá los nombres de tus proyectos activos separados por coma.\n"
printf "Ejemplo: ${CYAN}endeavor, meli, reader-copilot${NC}\n\n"
read -rp "Proyectos (Enter para saltar): " PROJECTS_RAW

# Parse and validate projects
PROJECTS=()
if [[ -n "$PROJECTS_RAW" ]]; then
  IFS=',' read -ra PROJECTS_ARRAY <<< "$PROJECTS_RAW"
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
fi

if [[ ${#PROJECTS[@]} -eq 0 ]]; then
  warn "No ingresaste proyectos. Podés crear proyectos después con /init."
else
  success "Proyectos: ${PROJECTS[*]}"
fi

# ============================================================================
# Step 4: Team members
# ============================================================================
header "Paso 4/4 — Team members"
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
# Copy vault to destination
# ============================================================================
header "Copiando vault"
mkdir -p "$VAULT_PATH"
# Use cp -R to copy; -n (no clobber) on first try, fall back to overwrite
cp -Rn "$VAULT_SRC"/ "$VAULT_PATH"/ 2>/dev/null || cp -R "$VAULT_SRC"/ "$VAULT_PATH"/
success "Vault copiado a ${VAULT_PATH}"

# ============================================================================
# Create project folder structures
# ============================================================================
header "Creando estructura de proyectos"

PROJECT_SUBDIRS=("meetings" "prds" "dailys" "planning" "decisions" "tickets")

for proj in "${PROJECTS[@]}"; do
  proj_path="${VAULT_PATH}/01-Projects/${proj}"
  for subdir in "${PROJECT_SUBDIRS[@]}"; do
    mkdir -p "${proj_path}/${subdir}"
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
date: $(date +%Y-%m-%d)
tags: [project]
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
# Replace/populate CLAUDE.md (using managed blocks for idempotency)
# ============================================================================
header "Configurando CLAUDE.md"

CLAUDE_MD="${VAULT_PATH}/.claude/CLAUDE.md"

if [[ -f "$CLAUDE_MD" ]]; then
  # Replace {{USER_NAME}} placeholder (only if still present)
  ESCAPED_USER="$(sed_escape "$USER_NAME")"
  sed -i '' "s/{{USER_NAME}}/${ESCAPED_USER}/g" "$CLAUDE_MD"

  # Build projects block
  PROJECTS_BLOCK=""
  if [[ ${#PROJECTS[@]} -gt 0 ]]; then
    for proj in "${PROJECTS[@]}"; do
      PROJECTS_BLOCK="${PROJECTS_BLOCK}- **${proj}** — \`01-Projects/${proj}/\`
"
    done
  else
    PROJECTS_BLOCK="- No hay proyectos configurados. Usá /init para crear uno.
"
  fi

  # Build team members block
  TEAM_BLOCK=""
  if [[ ${#TEAM_MEMBERS[@]} -gt 0 ]]; then
    for member in "${TEAM_MEMBERS[@]}"; do
      TEAM_BLOCK="${TEAM_BLOCK}- ${member}
"
    done
  else
    TEAM_BLOCK="- (no team members configurados)
"
  fi

  # Replace managed blocks (idempotent: works on first run and re-runs)
  # Use awk to replace content between BEGIN/END markers
  awk -v block="$PROJECTS_BLOCK" '
    /<!-- BEGIN MANAGED PROJECTS -->/ { print; printf "%s", block; skip=1; next }
    /<!-- END MANAGED PROJECTS -->/   { skip=0 }
    !skip { print }
  ' "$CLAUDE_MD" > "${CLAUDE_MD}.tmp" && mv "${CLAUDE_MD}.tmp" "$CLAUDE_MD"

  awk -v block="$TEAM_BLOCK" '
    /<!-- BEGIN MANAGED TEAM -->/ { print; printf "%s", block; skip=1; next }
    /<!-- END MANAGED TEAM -->/   { skip=0 }
    !skip { print }
  ' "$CLAUDE_MD" > "${CLAUDE_MD}.tmp" && mv "${CLAUDE_MD}.tmp" "$CLAUDE_MD"

  success "CLAUDE.md configurado para ${USER_NAME}."
else
  warn "No se encontró CLAUDE.md — lo podés configurar manualmente."
fi

# ============================================================================
# Configure templates with team members (safe — valid JS even without setup)
# ============================================================================
header "Configurando templates"

# Build a JS array string for team members
if [[ ${#TEAM_MEMBERS[@]} -gt 0 ]]; then
  TEAM_JS_ARRAY=""
  for member in "${TEAM_MEMBERS[@]}"; do
    ESCAPED_MEMBER="$(sed_escape "$member")"
    if [[ -n "$TEAM_JS_ARRAY" ]]; then
      TEAM_JS_ARRAY="${TEAM_JS_ARRAY}, \"${ESCAPED_MEMBER}\""
    else
      TEAM_JS_ARRAY="\"${ESCAPED_MEMBER}\""
    fi
  done
else
  # Empty array — templates will render an empty attendees section
  TEAM_JS_ARRAY=""
fi

# Replace managed team blocks in Meeting.md
MEETING_TPL="${VAULT_PATH}/Templates/Meeting.md"
if [[ -f "$MEETING_TPL" ]]; then
  awk -v members="$TEAM_JS_ARRAY" '
    /<!-- BEGIN MANAGED TEAM_MEMBERS -->/ { print; print "const teamMembers = [" members "];"; skip=1; next }
    /<!-- END MANAGED TEAM_MEMBERS -->/   { skip=0 }
    !skip { print }
  ' "$MEETING_TPL" > "${MEETING_TPL}.tmp" && mv "${MEETING_TPL}.tmp" "$MEETING_TPL"
  success "Template Meeting.md configurado."
fi

# Replace managed team blocks in Daily_Standup.md
STANDUP_TPL="${VAULT_PATH}/Templates/Daily_Standup.md"
if [[ -f "$STANDUP_TPL" ]]; then
  awk -v members="$TEAM_JS_ARRAY" '
    /<!-- BEGIN MANAGED TEAM_MEMBERS -->/ { print; print "const teamMembers = [" members "];"; skip=1; next }
    /<!-- END MANAGED TEAM_MEMBERS -->/   { skip=0 }
    !skip { print }
  ' "$STANDUP_TPL" > "${STANDUP_TPL}.tmp" && mv "${STANDUP_TPL}.tmp" "$STANDUP_TPL"
  success "Template Daily_Standup.md configurado."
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

printf "\n${BOLD}Próximos pasos (manuales):${NC}\n\n"
printf "  ${CYAN}1.${NC} Abrí Obsidian → 'Open folder as vault' → ${CYAN}${VAULT_PATH}${NC}\n"
printf "  ${CYAN}2.${NC} Instalá los plugins (guía: ${CYAN}System/plugin-setup-guide.md${NC})\n"
printf "  ${CYAN}3.${NC} Configurá Obsidian MCP para Claude Code:\n"
printf "     ${CYAN}claude mcp add obsidian -- npx -y obsidian-mcp ${VAULT_PATH}${NC}\n"
printf "  ${CYAN}4.${NC} (Opcional) Instalá la skill global vault-save:\n"
printf "     ${CYAN}cp ${SCRIPT_DIR}/skills/vault-save.md ~/.claude/commands/vault-save.md${NC}\n"
printf "     Después editá el archivo y reemplazá ${CYAN}{{VAULT_PATH}}${NC} con ${CYAN}${VAULT_PATH}${NC}\n"
printf "  ${CYAN}5.${NC} (Opcional) Inicializá Git para auto-backup:\n"
printf "     ${CYAN}cd ${VAULT_PATH} && git init && git add -A && git commit -m 'Initial vault'${NC}\n"
printf "  ${CYAN}6.${NC} Probá los slash commands:\n"
printf "     ${CYAN}cd ${VAULT_PATH} && claude${NC}\n"
printf "     ${CYAN}> /today${NC}\n"
printf "\n"
printf "  📖 Guía completa:    ${CYAN}${VAULT_PATH}/System/guia-obsidian-second-brain.md${NC}\n"
printf "  📋 Plugin setup:     ${CYAN}${VAULT_PATH}/System/plugin-setup-guide.md${NC}\n"
printf "  🔧 Asistente setup:  Corré ${CYAN}/setup-guide${NC} en Claude Code dentro del vault\n"
printf "\n"

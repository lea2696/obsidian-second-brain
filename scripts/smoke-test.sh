#!/usr/bin/env bash
set -euo pipefail

# ============================================================================
# Obsidian Second Brain — Smoke Test
# Validates repo structure, script safety, and content correctness.
# ============================================================================

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

PASS=0
FAIL=0

pass() { printf "${GREEN}PASS${NC} %s\n" "$1"; PASS=$((PASS + 1)); }
fail() { printf "${RED}FAIL${NC} %s\n" "$1"; FAIL=$((FAIL + 1)); }

check_file() {
  if [[ -f "${REPO_ROOT}/$1" ]]; then
    pass "File exists: $1"
  else
    fail "File missing: $1"
  fi
}

check_dir() {
  if [[ -d "${REPO_ROOT}/$1" ]]; then
    pass "Dir exists: $1"
  else
    fail "Dir missing: $1"
  fi
}

check_not_exists() {
  if [[ ! -e "${REPO_ROOT}/$1" ]]; then
    pass "Correctly absent: $1"
  else
    fail "Should not exist: $1"
  fi
}

check_not_in_file() {
  local file="$1"
  local pattern="$2"
  local desc="$3"
  if ! grep -q "$pattern" "${REPO_ROOT}/${file}" 2>/dev/null; then
    pass "$desc"
  else
    fail "$desc — found '$pattern' in $file"
  fi
}

# Like check_not_in_file but ignores printf/echo/comment lines (display-only text).
# Used for setup.sh where printed instructions may reference tools the script does NOT call.
check_not_in_executable_lines() {
  local file="$1"
  local pattern="$2"
  local desc="$3"
  # Strip lines that are comments, printf, echo, or here-doc display
  if ! grep -v -E '^\s*(#|printf|echo|cat\b)' "${REPO_ROOT}/${file}" 2>/dev/null | grep -q "$pattern"; then
    pass "$desc"
  else
    fail "$desc — found '$pattern' in executable lines of $file"
  fi
}

check_in_file() {
  local file="$1"
  local pattern="$2"
  local desc="$3"
  if grep -q "$pattern" "${REPO_ROOT}/${file}" 2>/dev/null; then
    pass "$desc"
  else
    fail "$desc — '$pattern' not found in $file"
  fi
}

printf "\n=== Obsidian Second Brain — Smoke Test ===\n\n"

# --- 1. setup.sh syntax check ---
printf "── setup.sh validation ──\n"
if bash -n "${REPO_ROOT}/setup.sh" 2>/dev/null; then
  pass "setup.sh passes bash -n syntax check"
else
  fail "setup.sh has syntax errors"
fi

# --- 2. setup.sh must NOT contain forbidden patterns ---
check_not_in_file "setup.sh" "python" "setup.sh has no python dependency"
check_not_in_file "setup.sh" "python3" "setup.sh has no python3 dependency"
check_not_in_executable_lines "setup.sh" "npx" "setup.sh has no npx dependency"
check_not_in_executable_lines "setup.sh" "npm" "setup.sh has no npm dependency"
check_not_in_executable_lines "setup.sh" "node " "setup.sh has no node dependency"
check_not_in_executable_lines "setup.sh" "git clone" "setup.sh does not clone repos"
check_not_in_executable_lines "setup.sh" "git init" "setup.sh does not init git"
check_not_in_executable_lines "setup.sh" "git add" "setup.sh does not stage files"
check_not_in_executable_lines "setup.sh" "git commit" "setup.sh does not commit"
check_not_in_executable_lines "setup.sh" "settings.json" "setup.sh does not touch settings.json"
check_not_in_executable_lines "setup.sh" "\.claude/settings" "setup.sh does not touch claude settings"
check_not_in_executable_lines "setup.sh" "vault-save" "setup.sh does not install vault-save"
check_not_in_executable_lines "setup.sh" "kepano" "setup.sh does not install kepano skills"
check_not_in_executable_lines "setup.sh" "obsidian-skills" "setup.sh does not clone obsidian-skills"
check_not_in_executable_lines "setup.sh" "rm -rf.*\.git" "setup.sh does not delete .git"

# --- 3. Slash commands exist ---
printf "\n── Slash commands ──\n"
COMMANDS=("today" "meeting" "ticket" "capture" "inbox" "decision" "status" "wrapup" "notion-sync" "init" "setup-guide")
for cmd in "${COMMANDS[@]}"; do
  check_file "vault/.claude/commands/${cmd}.md"
done

# --- 4. Templates exist ---
printf "\n── Templates ──\n"
TEMPLATES=("Meeting" "Daily_Standup" "Personal_Daily" "Ticket" "ADR" "New_Project")
for tpl in "${TEMPLATES[@]}"; do
  check_file "vault/Templates/${tpl}.md"
done

# --- 5. Documentation ---
printf "\n── Documentation ──\n"
check_file "README.md"
check_file "docs/guia-completa.md"
check_file "docs/presentacion-onboarding.md"
check_file "vault/System/guia-obsidian-second-brain.md"
check_file "vault/System/plugin-setup-guide.md"
check_file "vault/System/architecture-diagram.md"
check_file "vault/Dashboard.md"
check_file "vault/Quick Reference.md"
check_file "skills/vault-save.md"

# --- 6. PARA structure ---
printf "\n── Vault structure (PARA) ──\n"
PARA_DIRS=("vault/00-Inbox" "vault/01-Projects" "vault/02-Areas" "vault/03-Resources" "vault/04-Archive" "vault/05-Knowledge" "vault/Calendar" "vault/Templates" "vault/System")
for dir in "${PARA_DIRS[@]}"; do
  check_dir "$dir"
done

# --- 7. Things that should NOT exist ---
printf "\n── Exclusions ──\n"
check_not_exists "vault/.obsidian"
check_not_exists "vault/.git"

# --- 8. No real Notion IDs ---
printf "\n── Content safety ──\n"
# Notion page IDs look like 32-hex-char strings (with or without dashes)
if grep -rq '[0-9a-f]\{32\}' "${REPO_ROOT}/vault/" 2>/dev/null; then
  fail "Possible Notion ID found in vault/"
else
  pass "No Notion IDs in vault/"
fi

# No real project notes (only READMEs and templates should exist in vault/)
REAL_NOTES=$(find "${REPO_ROOT}/vault/01-Projects" -name "*.md" -not -name "README.md" 2>/dev/null | head -1)
if [[ -z "$REAL_NOTES" ]]; then
  pass "No real project notes in vault/01-Projects/"
else
  fail "Found real notes in vault/01-Projects/: ${REAL_NOTES}"
fi

# --- 9. Templates are valid without setup ---
printf "\n── Template safety ──\n"
check_not_in_file "vault/Templates/Meeting.md" '{{TEAM_MEMBERS}}' "Meeting.md has no raw {{TEAM_MEMBERS}} placeholder"
check_not_in_file "vault/Templates/Daily_Standup.md" '{{TEAM_MEMBERS}}' "Daily_Standup.md has no raw {{TEAM_MEMBERS}} placeholder"
check_in_file "vault/Templates/Meeting.md" "BEGIN MANAGED TEAM_MEMBERS" "Meeting.md uses managed blocks"
check_in_file "vault/Templates/Daily_Standup.md" "BEGIN MANAGED TEAM_MEMBERS" "Daily_Standup.md uses managed blocks"

# --- 10. CLAUDE.md uses managed blocks ---
printf "\n── CLAUDE.md structure ──\n"
check_in_file "vault/.claude/CLAUDE.md" "BEGIN MANAGED PROJECTS" "CLAUDE.md has managed projects block"
check_in_file "vault/.claude/CLAUDE.md" "END MANAGED PROJECTS" "CLAUDE.md has end managed projects block"
check_in_file "vault/.claude/CLAUDE.md" "BEGIN MANAGED TEAM" "CLAUDE.md has managed team block"
check_in_file "vault/.claude/CLAUDE.md" "END MANAGED TEAM" "CLAUDE.md has end managed team block"

# --- 11. Frontmatter consistency (date vs created) ---
printf "\n── Frontmatter consistency ──\n"
if grep -rq "^created:" "${REPO_ROOT}/vault/Templates/" 2>/dev/null; then
  fail "Templates use 'created:' instead of 'date:' in frontmatter"
else
  pass "Templates consistently use 'date:' in frontmatter"
fi

# --- 12. ADR uses project-scoped numbering ---
printf "\n── ADR numbering ──\n"
check_in_file "vault/Templates/ADR.md" "projectDecisionsPath\|startsWith(projectDecisionsPath" "ADR.md counts ADRs per project, not globally"

# --- Summary ---
printf "\n=== Results ===\n"
printf "Passed: ${GREEN}${PASS}${NC}\n"
printf "Failed: ${RED}${FAIL}${NC}\n\n"

if [[ $FAIL -gt 0 ]]; then
  printf "${RED}Some checks failed!${NC}\n"
  exit 1
else
  printf "${GREEN}All checks passed!${NC}\n"
  exit 0
fi

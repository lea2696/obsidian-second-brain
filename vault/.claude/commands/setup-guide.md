# Skill: Setup Guide — Onboarding Assistant

Guide the user through post-setup configuration. This is a read-only assistant that explains steps and checks status — it does NOT modify files unless the user explicitly asks.

## Usage
User says: `/setup-guide` or "help me set up" or "what do I need to configure"

## Steps

1. **Check vault structure** — verify that the PARA folders exist:
   - `00-Inbox/`, `01-Projects/`, `02-Areas/`, `03-Resources/`, `04-Archive/`, `05-Knowledge/`
   - `Calendar/`, `Templates/`, `System/`
   - `.claude/commands/` with slash command files
   - Report what's present and what's missing.

2. **Check CLAUDE.md** — verify that `.claude/CLAUDE.md` exists and has been personalized:
   - Does it still have `{{USER_NAME}}`? → Tell the user to run `./setup.sh` or replace manually.
   - Does it have projects listed? → Show them.

3. **Show Obsidian plugin checklist** — explain what plugins to install and how:
   - [ ] **Dataview** — Settings: Enable JavaScript Queries ON, Enable Inline JavaScript Queries ON
   - [ ] **Tasks** — Default config works
   - [ ] **Templater** — Settings: Template folder = `Templates`, Trigger on new file creation ON, Folder template: `Calendar` → `Templates/Personal_Daily.md`
   - [ ] **Calendar** — Default config works
   - [ ] **Periodic Notes** — Settings: Daily Notes ON, Format `YYYY-MM-DD`, Template `Templates/Personal_Daily.md`, Location `Calendar`. Disable core "Daily Notes" plugin.
   - [ ] **QuickAdd** — Optional, for macros
   - [ ] **Git (Obsidian Git)** — Optional, for auto-backup. Settings: Interval 30 min, Push on backup ON.
   - Remind: Settings → Community plugins → Turn on community plugins first.

4. **Show MCP configuration checklist** — explain how to set up each MCP:
   - [ ] **Obsidian MCP** (recommended): `claude mcp add obsidian -- npx -y obsidian-mcp /path/to/vault`
   - [ ] **Granola MCP** (optional): `claude mcp add granola -- npx -y @anthropic-ai/claude-code-mcp-server --server=granola`
   - [ ] **Notion MCP** (optional): Connect from claude.ai → Settings → Connected Apps → Notion

5. **Show optional extras checklist:**
   - [ ] **vault-save global skill**: Copy `skills/vault-save.md` from the starter kit repo to `~/.claude/commands/vault-save.md`, then replace `{{VAULT_PATH}}` with the actual vault path.
   - [ ] **kepano/obsidian-skills**: `git clone https://github.com/kepano/obsidian-skills.git /tmp/obsidian-skills && cp /tmp/obsidian-skills/commands/*.md .claude/commands/ && rm -rf /tmp/obsidian-skills`
   - [ ] **Git backup**: `git init && git add -A && git commit -m "Initial vault"` then `gh repo create my-vault --private --source=. --push`

6. **Suggest testing** — tell the user to try:
   - `/today` — should create a daily note
   - `/meeting` — should prompt for project and topic
   - `/ticket` — should create a ticket
   - `/status` — should show vault overview

7. **Point to documentation:**
   - Plugin setup: `System/plugin-setup-guide.md`
   - Daily usage: `System/guia-obsidian-second-brain.md`
   - Full guide: see `docs/guia-completa.md` in the starter kit repo

## Important
- Do NOT modify files automatically. Only explain and guide.
- If the user asks you to perform a specific action (e.g., "configure the MCP for me"), then do it.
- Keep instructions practical and copy-pasteable.

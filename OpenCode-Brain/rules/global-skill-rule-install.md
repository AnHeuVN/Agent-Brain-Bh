# Global Skill & Rule Installation (Always Global)

> Applies whenever the user asks to install, add, or update any skill or rule (from a repo/folder, URL, plugin, or inline text).

## 1. Always Install Globally

- **ALWAYS** install new skills and rules into the **global OpenCode config** so every project can use them:
  - Skills: `C:\Users\ADMIN\.config\opencode\skills\<skill-name>\SKILL.md` (plus `references/`, `scripts/`, `assets/` if present).
  - Rules: `C:\Users\ADMIN\.config\opencode\rules\<rule-name>.md`, AND add/merge the rule content into `C:\Users\ADMIN\.config\opencode\AGENTS.md` (the active global instruction file loaded for every project).
- **NEVER** install project-local only (`.opencode/skills`, `.agents/skills`, `.opencode/opencode.json`, project `AGENTS.md`) unless the user explicitly says "project-only" / "chỉ cho project này".
- Do not ask again whether to install global or local; global is the default.

## 2. Deduplication

- Before installing, check whether a skill/rule with the same name already exists globally.
- If identical content -> **skip** (do not create a duplicate copy).
- If different/newer -> **update in place** (same folder/file), never create a second copy under another name.
- Do not install `skill-web/`-type web-only folders unless the user explicitly asks.

## 3. Safety & Backup

- Security gate still applies: inspect source before installing (see `download-skill-rule.md`).
- Back up existing global rules/skills before overwriting (e.g., `C:\Users\ADMIN\.config\opencode\backup-<name>-<timestamp>\`).
- Delete/replace old files via Recycle Bin, never permanent delete.

## 4. Verify & Report

- After install: verify files exist and content matches the source (UTF-8, valid frontmatter `name`/`description` for skills).
- OpenCode hot-reloads config/skills; no restart needed.
- Report briefly: what was installed, updated, skipped, and the exact global paths.

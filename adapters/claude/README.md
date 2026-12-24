# Claude Code Adapter — Vicentinos

- Skills: copy into `.claude/skills/<name>/SKILL.md` (project) or `~/.claude/skills/<name>/SKILL.md` (user).
- Skills trigger automatically based on frontmatter `description`, or via `/skill-name`.
- Agents: optional subagents under `.claude/agents/*.md`.
- Hooks: `.claude/settings.json` (PreToolUse/PostToolUse). Enable manually; not global by default.
- Project instructions: keep referencing Vicentinos `CLAUDE.md` — do not modify the original.

Note: Claude Code requires a `SKILL.md` file; frontmatter fields `name` and `description` are required.

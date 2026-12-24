# Vicentinos AI Config

A standalone project containing knowledge and configurations specific to the **Controle Vicentinos** system. Fully independent — works without the AI Toolkit, and vice‑versa.

## Purpose
- Store project‑specific architecture, business rules, agents, workflows, hooks, adapters, and references.
- Provide reusable configurations for Claude Code, OpenAI Codex, Gemini CLI, and GitHub Copilot.
- Never modify the original Vicentinos project; all files sit beside it.

## Structure

```
vicentinos-ai-config/
├── README.md
├── instructions/       # High‑level project descriptions and business‑rule docs
│   ├── project-architecture.md
│   └── business-rules.md
├── skills/             # Agent Skills for Vicentinos context
│   ├── project-architecture/
│   │   └── SKILL.md
│   └── business-rules/
│       └── SKILL.md
├── agents/             # Role‑based agents (Architect, Developer, Reviewer, Test Engineer)
│   ├── software-architect/
│   ├── senior-developer/
│   ├── code-reviewer/
│   └── test-engineer/
├── workflows/          # Reusable process flows
│   ├── feature-development/
│   ├── bug-fixing/
│   ├── code-review/
│   └── refactoring/
├── hooks/              # Common hooks + adapters
│   ├── common/
│   └── adapters/
├── mcp/                # MCP server integration guide (no secrets stored)
├── adapters/           # Platform‑specific adapters (claude, codex, gemini, copilot)
├── manifest/           # Component registry (versions, deps)
├── tests/              # Structural validation scripts
├── IMPLEMENTATION-STATUS.md
├── .gitignore
├── CONTRIBUTING.md
└── LICENSE
```

## Quick Reference
- **Instructions** → `instructions/`
- **Skills** → `skills/<category>/<name>/SKILL.md`
- **Agents** → `agents/<role>/AGENT.md`
- **Workflows** → `workflows/<name>/WORKFLOW.md`
- **Hooks** → `hooks/common/` + `hooks/adapters/`
- **Adapters** → `adapters/<platform>/README.md`
- **MCP** → `mcp/README.md`

## Install as marketplace skill (Claude Code / Codex / Gemini / Copilot)

Because this repo follows the same layout as the **ai-toolkit**, you can install it into any project (including `vicentinos/`) with the toolkit CLI:

```bash
# From inside the target project folder
npx ai-toolkit install --platform claude --skill business-rules
npx ai-toolkit install --platform claude --skill project-architecture
npx ai-toolkit install --platform claude --skill security-audit
# repeat for codex, gemini or copilot as needed
```

Or copy manually:

```bash
cp -r skills/business-rules <project>/.claude/skills/business-rules
cp -r skills/project-architecture <project>/.claude/skills/project-architecture
```

## License

MIT

# ANTIGRAVITY.md

## Active Design Skills
Always apply these design skills to all UI work in this project:
- /impeccable         enforce project design language from .impeccable.md
- /frontend-design    distinctive typography, color, spacing before code
- /ui-ux-pro-max      apply sector-appropriate visual style
- Use /ui [desc]      for all new components (21st.dev Magic)
- Run /accessibility-review on all generated UI components

## Antigravity Commands Integration
- Added local command: `/evaluate-repository`
- Command path: `commands/engineering/evaluate-repository.md`
- Use it for static trust/safety review before adopting external repos, plugins, hooks, or command packs.
- Added curated commands from awesome patterns:
  - `/design-review` -> `commands/product/design-review.md`
  - `/create-prd` -> `commands/product/create-prd.md`
  - `/optimize-ui` -> `commands/product/optimize-ui.md`

## Project Brain

### Stack
- Frontend and design work follows project rules in `rules/` and design skills listed above.
- Agent workflows are defined in `agents/`.
- Reusable command playbooks are in `commands/`.

### Skill Paths (Universal)
All skills are available at both paths below — use whichever matches your environment:
- **Cursor**: `~/.cursor/skills/<skill-name>/SKILL.md`
- **Antigravity**: `~/.gemini/antigravity/skills/<skill-name>/SKILL.md`

### High-Value Commands
- Quality gates: run lint, typecheck, and test before merge.
- Review flow: code review -> tests -> architecture/compliance -> docs -> orchestration.

### Conventions
- Prioritize correctness, security, and maintainability over cosmetic style.
- Document behavior/API changes immediately after implementation.
- Avoid destructive git operations unless explicitly requested.

## References
- [Cursor 6-Agent Workflow](docs/cursor-6-agent-workflow.md)
- [Cursor Productivity Structure](docs/cursor-productivity-structure.md)

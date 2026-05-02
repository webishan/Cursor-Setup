# Cursor Productivity Structure

This project now includes a productivity-focused structure inspired by your reference workflow.

## Structure

- `.cursor/agents/` - specialized reviewers and orchestrators
- `.cursor/commands/` - reusable command playbooks (`fix-issue`, `deploy`, `pr-review`)
- `.cursor/hooks/` - guardrail scripts (`pre-commit`, `lint-on-save`)
- `.cursor/rules/` - scoped coding standards (`frontend`, `api`, `database`)
- `.cursor/skills/` - situational skill packs (e.g., `frontend-design`)
- `.cursor/settings.json` - control-center style permissions and hook wiring

## Recommended Usage

1. Keep `.cursor/agents/` focused on role behavior.
2. Put repeatable task runbooks in `.cursor/commands/`.
3. Keep `.cursor/rules/` short and scoped by glob patterns.
4. Use `.cursor/skills/` for recurring context the model should auto-apply.
5. Treat `.cursor/settings.json` as policy; review it before tightening permissions.

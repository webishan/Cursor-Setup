# Cursor 6-Agent Workflow

This project mirrors the "6 Agents for Building SaaS" concept, adapted for Cursor.

## Agent Files

All agent definitions live in `.cursor/agents/`:

- `doc-generator.md`
- `code-reviewer.md`
- `architecture-reviewer.md`
- `test-writer.md`
- `compliance-reviewer.md`
- `orchestrator.md`

## What Each Agent Does

- `doc-generator`: keeps docs in sync with code changes.
- `code-reviewer`: catches correctness, security, and quality issues.
- `architecture-reviewer`: flags structural coupling and scale risks.
- `test-writer`: adds tests and validates changed behavior.
- `compliance-reviewer`: checks implementation readiness for common controls.
- `orchestrator`: merges all findings into one priority-ranked briefing.

## Cursor Mapping Notes

In Claude Code, agent YAML includes model/tool/background fields. In Cursor, practical equivalents are:

- Define behavior in `.cursor/agents/*.md`.
- Run focused checks via subagent roles.
- Use one orchestrator pass to unify findings.
- Keep project guidance persistent via `.cursor/rules/*.mdc`.

## Recommended Session Flow

Use this quick order during active development:

1. Implement feature/fix.
2. Run `code-reviewer`.
3. Run `test-writer`.
4. Run `architecture-reviewer` for larger changes.
5. Run `compliance-reviewer` before release-sensitive updates.
6. Run `doc-generator`.
7. Run `orchestrator` for a final actionable summary.

## Suggested Trigger Times

- After modifying logic: `code-reviewer`, `test-writer`
- Before merge: `architecture-reviewer`, `compliance-reviewer`
- After behavior/API changes: `doc-generator`
- Before handoff/deploy: `orchestrator`

# Cursor & Antigravity Setup Backup

Full IDE setup for both Cursor and Antigravity, including skills, rules, MCP servers, hooks and extensions.

## Quick Start
```powershell
git clone https://github.com/webishan/Cursor-Setup.git
cd Cursor-Setup
powershell -File RESTORE.ps1
```
**Follow the [SETUP.md](SETUP.md) guide immediately after cloning to configure your API tokens and paths.**

## What's Included
- **Dual Installation**: Native support for both Cursor (`.cursor`) and Antigravity (`.gemini\antigravity`).
- **100+ Advanced Skills**: Comprehensive GSD workflow suite, fintech, advanced UI/UX (framer-motion, impeccable), and accessibility agents.
- **39+ Specialized Agents**: Reviewers (architecture, compliance), generators (test, doc), and the GSD agentic workforce.
- **7+ Command Playbooks**: Production-ready playbooks for PRDs, UI optimization, and repo evaluation.
- **10+ Smart Rules**: Scoped `.mdc` rules for frontend, database, API, and automatic token optimization.
- **Premium MCP Servers**: Multi-agent orchestration (Ruflo), knowledge graphing (Graphify), and domain tools (Stripe, Plaid, Supabase, etc.).
- **Automatic Token Optimization**: Built-in "Caveman Mode" and AI-optimized ignore files.

## After Restoring (Both Assistants)
Fill in your API keys in mcp.json:
- FIGMA_API_KEY
- STRIPE_SECRET_KEY
- GITHUB_TOKEN
- SUPABASE_URL and KEY

## References & Docs
- [Cursor 6-Agent Workflow](docs/cursor-6-agent-workflow.md) — multi-agent orchestration pattern
- [Cursor Productivity Structure](docs/cursor-productivity-structure.md) — recommended project structure

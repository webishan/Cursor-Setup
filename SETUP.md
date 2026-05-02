# Initial Setup & Configuration Guide

Welcome to the Cursor & Antigravity Setup! This guide will help you configure your API tokens and environment-specific paths after cloning the repository.

## 1. Automated Setup
First, run the restore script to initialize the project structure and install global dependencies:

```powershell
powershell -File RESTORE.ps1
```

This script will:
- Create global skill/rule directories.
- Install required npm tools (Graphify, Ruflo, Caveman, UIPro).
- **Create your local configuration files** (`mcp.json`, `mcp-fintech.json`, `hooks.json`) from templates.

## 2. API Token Configuration
You must manually fill in your API tokens in the following files. These files are listed in `.gitignore` to ensure your keys are never leaked to GitHub.

### `mcp.json` & `mcp-fintech.json`
Open these files and replace the placeholders with your actual keys:

| Service | Key Needed | Where to get it |
|---------|------------|-----------------|
| **Magic MCP** | `API_KEY` | [21st.dev](https://21st.dev) |
| **GitHub** | `GITHUB_TOKEN` | [GitHub Settings > Tokens (Classic)](https://github.com/settings/tokens) |
| **Figma** | `FIGMA_API_KEY` | [Figma Settings > Personal Access Tokens](https://www.figma.com/settings) |
| **Stripe** | `STRIPE_SECRET_KEY` | [Stripe Dashboard > Developers > API Keys](https://dashboard.stripe.com/apikeys) |
| **Supabase** | `URL` & `KEY` | [Supabase Project Settings > API](https://supabase.com/dashboard/project/_/settings/api) |

### `hooks.json` (Important for Windows Users)
This file tracks your AI sessions and provides context. You **must** update the absolute paths in this file to match your Windows username:

- Replace `C:\\Users\\YOUR_USERNAME` with your actual Windows user path (e.g., `C:\\Users\\JohnDoe`).

## 3. Verify Installation
Once you've filled in your keys, restart Cursor or Antigravity. You can verify the setup by running:

- `/gsd-graphify build` (to initialize your codebase graph).
- `/evaluate-repository` (to test a command playbook).
- `/caveman` (to test the token-optimization skill).

## 4. Contributing
If you add new skills or agents to this repository, please categorize them in the appropriate subdirectories under `skills/` or `agents/` and update the `RESTORE.ps1` script if necessary.

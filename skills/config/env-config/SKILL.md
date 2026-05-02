---
alwaysApply: false
---

# Environment & Config Skill

## Auto-trigger when:
- Setting up a new project
- User mentions .env, environment variables, deployment
- Configuring Next.js, Vite, or any build tool

## Rules
- NEVER hardcode API keys or secrets in code
- Always use .env files, never commit them
- Always have .env.example with dummy values
- Use different .env for dev, staging, production
- Validate all env vars at startup with zod

## Standard .env structure
DATABASE_URL=
NEXT_PUBLIC_API_URL=
JWT_SECRET=
STRIPE_SECRET_KEY=
STRIPE_WEBHOOK_SECRET=

## Next.js specific
- NEXT_PUBLIC_ prefix for client-side vars only
- Never expose secret keys with NEXT_PUBLIC_ prefix
- Use next.config.js env validation

## Deployment Checklist
- [ ] All env vars set in production
- [ ] No secrets in git history
- [ ] .env in .gitignore
- [ ] .env.example committed with dummy values

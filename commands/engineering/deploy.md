# deploy

Use this before shipping.

## Pre-deploy checklist
1. Confirm target environment.
2. Run quality gates (lint, typecheck, tests).
3. Verify required environment variables and secrets.
4. Generate a concise release summary.
5. Confirm rollback path.

## Output
- deploy readiness status: ready / blocked
- blocking items (if any)
- next command sequence

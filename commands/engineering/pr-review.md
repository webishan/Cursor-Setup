# pr-review

Use this to produce a merge readiness review.

## Workflow
1. Inspect full diff against base branch.
2. Classify findings by severity:
   - Critical
   - Warning
   - Suggestion
3. Verify tests and docs coverage for changed behavior.
4. Summarize unresolved risks.

## Output
- merge verdict: pass / needs changes
- prioritized findings with file references
- recommended follow-up tasks

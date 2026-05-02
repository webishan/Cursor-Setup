# /evaluate-repository Command

## Purpose
Static trust and safety review before adopting any external repository, plugin, hook, or command pack into the project.

## When to Use
Run this command before:
- Installing a new npm/npx package
- Adopting a new Cursor/Antigravity skill pack
- Adding a new MCP server
- Importing a new hook or workflow bundle

## Review Checklist

### Source & Authenticity
- [ ] Is the repository author/org verifiable and reputable?
- [ ] Does the package have a meaningful publish history (not brand new with no history)?
- [ ] Is the source code publicly auditable?

### Security
- [ ] Does it request unusual permissions or system access?
- [ ] Does it make unexpected network calls?
- [ ] Does it require API keys or secrets? Are they scoped correctly?
- [ ] Does it modify system files outside its expected scope?

### Quality
- [ ] Does it have tests?
- [ ] Is the documentation complete?
- [ ] Is it actively maintained (recent commits, issues addressed)?

### Integration Risk
- [ ] Will it conflict with existing skills, rules, or configurations?
- [ ] Are its side effects reversible?

## Outcome
- **Approved**: Add to project with appropriate scope.
- **Conditional**: Adopt only specific pieces, not the full bundle.
- **Rejected**: Document reason and add to blocklist.

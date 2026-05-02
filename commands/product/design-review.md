# /design-review Command

## Purpose
Conduct a structured visual and UX audit of the current component or page before shipping.

## When to Use
- Before marking a UI task as complete
- When a component feels visually inconsistent or "off"
- After generating new UI with AI to verify quality

## Review Process

### Visual Hierarchy
- [ ] Is there a clear primary focal point?
- [ ] Does the typography scale (h1 → h2 → body → caption) feel intentional?
- [ ] Is whitespace consistent and generous?

### Color & Contrast
- [ ] Do all text/background combinations meet WCAG AA contrast (4.5:1 for body, 3:1 for large text)?
- [ ] Is the color palette consistent with the design system?
- [ ] Are interactive states (hover, focus, active, disabled) visually distinct?

### Spacing & Layout
- [ ] Is spacing based on the design system's scale (4px / 8px grid)?
- [ ] Are components aligned to a consistent grid?
- [ ] Does the layout hold at all breakpoints (mobile, tablet, desktop)?

### Motion & Interaction
- [ ] Do transitions feel smooth and purposeful (not jarring)?
- [ ] Is there feedback for all user interactions (loading, success, error)?
- [ ] Are animations reduced/disabled for users who prefer reduced motion?

### Component Consistency
- [ ] Does this component match the existing design language?
- [ ] Are button styles, input styles, and card styles consistent?

## Outcome
List specific improvements needed and apply them before shipping.

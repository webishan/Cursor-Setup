# /optimize-ui Command

## Purpose
Systematically optimize an existing UI component or page for performance, accessibility, and visual quality.

## When to Use
- When a UI component feels slow, heavy, or visually mediocre
- Before shipping a page to production
- After a design review flags issues

## Optimization Checklist

### Performance
- [ ] Are images using `next/image` or equivalent with lazy loading?
- [ ] Are fonts loaded with `font-display: swap`?
- [ ] Are animations using CSS transforms (not layout properties like `width`/`height`)?
- [ ] Are heavy components code-split / lazy loaded?
- [ ] Are API calls debounced or cached where appropriate?
- [ ] Is there unnecessary re-rendering? (Check with React DevTools)

### Bundle Size
- [ ] Are unused imports removed?
- [ ] Are large libraries (lodash, moment) replaced with lighter alternatives?
- [ ] Are icon libraries tree-shaken (importing individual icons, not entire packs)?

### Accessibility
- [ ] Do all interactive elements have visible focus rings?
- [ ] Are all images given meaningful `alt` text?
- [ ] Do form fields have associated `<label>` elements?
- [ ] Is the tab order logical?
- [ ] Are color-only cues supplemented with text or icons?
- [ ] Does the component work with keyboard-only navigation?

### Visual Polish
- [ ] Apply `/design-review` checklist
- [ ] Check for pixel-imperfect spacing (should be on 4/8px grid)
- [ ] Ensure loading/empty/error states are all designed (not just the happy path)
- [ ] Ensure micro-animations are subtle and purposeful

### Code Quality
- [ ] Are magic numbers replaced with design tokens?
- [ ] Is responsive behavior tested at sm/md/lg/xl breakpoints?
- [ ] Are PropTypes or TypeScript interfaces defined for all props?

## Outcome
Apply all relevant fixes and re-run `/design-review` to confirm quality.

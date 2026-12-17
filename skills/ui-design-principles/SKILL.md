---
name: ui-design-principles
description: >-
  Apply core UI and UX craft principles when designing, building, reviewing, or
  polishing web or app interfaces—covering tables, dark mode elevation, color
  hierarchy, spacing, controls, forms, errors, loading skeletons, and motion.
---

# UI Design Principles

Use this skill when creating new UI screens or components, auditing existing views, or polishing visual hierarchy, tables, forms, dark mode, and interaction states.

## Review Checklist (Run on Every Screen)

1. **Grouping by proximity, not lines** — `gap(inside) < gap(between)` (e.g. `4 / 8 / 16 / 24px`). Remove redundant borders and divider lines whenever whitespace can separate groups.
2. **Contrast & accessibility** — Body text `>= 4.5:1`, large text & UI controls `>= 3:1` (on white, `#767676` is the lightest passing gray). Add dark scrim overlays behind text on bright imagery. Never communicate errors or states by color alone (`icon + text + color`).
3. **Dark mode elevation = lighter surface** — Avoid pure `#000000` backgrounds (except dedicated high-contrast/terminal modes). Shadows disappear on dark surfaces; elevate dropdowns, popovers, tooltips, and dialogs by stepping their surface lighter (roughly `+5%` to `+12%` toward light ink).
4. **Hit areas >= 44×44 px** — Pad icon buttons invisibly so small icons sit inside comfortable touch/click targets, and make full option/checkbox rows clickable.
5. **Tables built for scanning** — Left-align text/labels, **right-align numbers** (headers and cells, with `tabular-nums`), set headers apart visually, highlight the active sort column and arrow, use soft rows or hairline horizontal dividers (never vertical gridlines), give rows vertical breathing room, and keep cells to one line with ellipsis truncation.
6. **Clear control & button hierarchy** — Differentiate primary, secondary, ghost, and destructive (`danger`/red) buttons. Reserve primary/brand accent color for crucial actions and active selection states. Show 2–4 mutually exclusive options inline (segmented control / radios) instead of burying them in a dropdown.
7. **Concentric geometry & consistent iconography** — Inner radii should be smaller than outer container radii (`outer - padding`). Stick to one flat/vector icon style and one primary typeface per theme.
8. **Human, specific microcopy** — Use action-specific labels (*"Delete theme"* / *"Keep"* instead of *"OK"* / *"Cancel"*), verb-free nav labels (*"Order history"* not *"View order history"*), and descriptive search placeholders that tell users what they can look up.
9. **Actionable errors & forms** — Keep forms single-column with labels above inputs, minimal fields, and format masks/placeholders. Place validation messages beside the offending field, preserve user input, state *what* went wrong and *how to fix it*, and pair page errors with a **Retry** action.
10. **Perceived speed & motion** — Skip loaders under ~1s (delay reveal `150–300ms`); for longer waits, render content-shaped **skeletons** instead of spinners or empty text to prevent layout shift. Keep UI transitions `150–300ms` (`ease-out` enter, `ease-in` exit) and honor `prefers-reduced-motion: reduce`.

## Audit & Polish Workflow

1. **Respect the project's design system first.** Read any `DESIGN.md`, theme token files, or ADRs before changing styles so improvements strengthen the existing visual language rather than fighting it.
2. **Fix shared primitives before one-off screens.** Upgrade tokens (`--color-surface-raised`, spacing, table mixins, button variants, error states, skeletons) so every screen benefits consistently.
3. **Verify across modes and breakpoints.** Check dark mode, light mode, narrow/mobile viewports, keyboard focus rings, and contrast ratios after edits.

## Full Reference

For the complete rule catalog across tables, surfaces, color, typography, layout, controls, forms, feedback, and motion, read [references/principles.md](./references/principles.md).

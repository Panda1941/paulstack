---
name: ui-design-principles
description: Paul's UI preferences and the generic AI looks to avoid. Use when designing, building, or polishing a web or app interface in a project that has no design skill of its own.
---

# UI Design Principles

The project's design system, tokens, and past design decisions win over this list. Fix shared tokens and components before single screens, and look at the rendered result in every theme and width the project supports.

**Avoid these defaults** unless the project already uses them: cream or beige backgrounds, purple gradients, italic accent words in headlines, "01 / 02 / 03" section labels, small monospace labels above headings, pill-shaped everything, boxes inside boxes, and a grid of identical cards where a list would scan faster.

**Preferences:**

- Group with spacing before lines and borders.
- Tables: numbers right-aligned with `tabular-nums`, one line per cell, soft row dividers, no vertical lines, sorted column marked.
- Dark mode: raise a surface by making it lighter, since shadows disappear. No pure black.
- Save the accent color for the main action and the active state. Destructive actions are red.
- Show 2 to 4 options inline instead of in a dropdown.
- Buttons say what happens ("Delete theme" / "Keep"), not "OK" / "Cancel".
- Errors sit next to the field, keep what was typed, and say how to fix it. A failed page gets a Retry button.
- Slow loads get content-shaped skeletons, shown after a short delay so fast ones don't flicker.

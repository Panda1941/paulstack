# Core UI & UX Design Principles Reference

Distilled reference rules for designing and auditing web and application interfaces.

## 1. Data Tables & Lists

1. **Right-align numbers (headers and cells)** with `font-variant-numeric: tabular-nums` so digits and decimals align vertically for instant comparison. Left-align text, entity names, and descriptions.
2. **Set headers apart** using muted text, distinct weight/size, or a subtle header background tint so column labels never blend into the first data row.
3. **Show what's sorted** — emphasize the active column header (higher contrast ink / weight) alongside a clear directional arrow (`aria-sort`).
4. **Soft lines, not a grid** — separate rows with spacing, subtle zebra tint, or faint horizontal dividers. Never draw heavy vertical cell borders or full boxes around every cell.
5. **Give rows room** — generous vertical cell padding makes wide tables far easier to scan than cramped rows.
6. **One line per cell** — prevent multi-line row height jitter with `white-space: nowrap` and `overflow: hidden; text-overflow: ellipsis` on variable-length text cells.
7. **Use lists for homogeneous items, cards for rich heterogeneous blocks** — repeating identical records scan faster as a unified list/table than as separate floating cards with heavy gaps.

## 2. Color, Contrast & Dark Mode

1. **Avoid pure `#000000`** for standard dark backgrounds; prefer deep charcoal or tinted near-black surfaces to reduce eye strain and halation.
2. **Dark mode elevation means lighter, not shadow** — drop shadows vanish on dark surfaces. Differentiate floating layers (dropdowns, tooltips, popovers, dialogs, snackbars) by raising their background tone slightly (typically `+5%` to `+12%` toward light ink).
3. **Keep separate palettes for dark and light modes** — desaturate bright accents in dark mode so they do not vibrate, and deepen accents/semantic colors in light mode so they maintain contrast on white.
4. **Limit accent color to crucial elements** — primary CTAs, active nav/tab indicators, focus rings, and key selection states. Overusing the brand hue weakens hierarchy.
5. **Selection color in navigation** — use two tones (muted default + single active color) rather than rainbow-colored nav items.
6. **Color psychology for destructive actions** — style irreversible/destructive actions (Delete, Clear all, Remove) in red/danger tones, never in primary brand blue/purple.
7. **Meet WCAG AA contrast** — `>= 4.5:1` for normal body text, `>= 3:1` for large text and non-text UI components. On pure white, `#767676` is the lightest gray that passes `4.5:1`.
8. **Scrim overlays on images** — whenever text sits over photography or bright artwork, add a dark gradient overlay behind the text.
9. **Smooth gradients** — spread gradient color stops further apart so transitions read softly instead of harsh bands.

## 3. Layout, Spacing & Geometry

1. **Group by proximity, not by lines** — keep `gap(inside)` strictly smaller than `gap(between)` on a consistent scale (`4 / 8 / 16 / 24px`). Prefer whitespace over horizontal rules and extra borders.
2. **Avoid border clutter** — every border adds visual noise; remove nested boxes inside boxes when surface tone or spacing already defines the boundary.
3. **Concentric border radii** — inner elements inside rounded containers should use a smaller radius (`inner ≈ outer - padding`) so corners look optically parallel.
4. **Limit prose line length** — constrain paragraphs in characters (`~60–75ch`) rather than letting long text stretch edge-to-edge on wide screens.
5. **Consistent vertical alignment** — when pairing icons with multi-line text, keep all text lines aligned to one left edge (don't wrap text underneath the icon).
6. **Card padding & breathing room** — leave comfortable outer padding inside cards and generous margins between sections.
7. **No internal scroll traps in cards** — truncate long card descriptions and provide a *"See more"* / expand control instead of a tiny inner scrollbar.
8. **Prompt scrolling naturally** — avoid oversized dead whitespace above the fold; let the start of the next section peek into view.
9. **Responsive grids** — test grid column counts across breakpoints so cards fill rows cleanly without awkward orphan holes.
10. **Visual flow (Gutenberg / Z-pattern)** — place primary CTAs at the natural end of the scan path rather than stranded away from the content that motivates them.

## 4. Typography & Iconography

1. **One typeface per theme** — build hierarchy with weight, size, and muted ink rather than mixing unrelated font families.
2. **Fewer font sizes** — stick to a small, purposeful type scale (display/page title, section heading, body, dense UI/label, caption) instead of arbitrary one-off sizes.
3. **Simple, flat, consistent icons** — use one coherent icon set (consistent stroke weight, cap style, filled vs. outlined). Avoid mixing decorative 3D/gradient icons with minimal UI icons.
4. **Icon + Label for abstract menu items** — pair simple icons with labels in menus and navigation drawers to aid rapid recognition.
5. **Avoid logo repetition** — don't plaster the brand logo multiple times on one page; use a clear headline that states what the page does.

## 5. Controls, Buttons & Selection

1. **Hit areas >= 44×44 px** — give icon buttons invisible padding to reach comfortable tap/click targets, and bind labels so clicking anywhere on a checkbox/radio row toggles it.
2. **Button padding proportion** — horizontal padding should be roughly `2×` vertical padding (`padding-inline >= 2 * padding-block`).
3. **Clear button hierarchy** — never give primary and secondary actions identical solid fills; use solid accent for the main CTA, outlined/subtle for secondary, ghost/text for low-priority actions, and red/danger for destructive confirmations.
4. **Make selected items pop** — active options should stand out clearly (background tint, border/ring, and/or ink change), not just a faint tick.
5. **Make clickable cards look clickable** — provide explicit affordances (hover border/lift, chevron, or action button).
6. **2–4 Option Rule** — when choosing between 2 and 4 options, display them inline (segmented toggle or radio group) instead of hiding them inside a dropdown. Reserve dropdowns for 5+ options.
7. **Checkboxes vs. radios** — checkboxes for multi-select, radio buttons (or single-choice segmented controls) for mutually exclusive selection.
8. **Hick's Law** — minimize upfront choices; tuck rare or advanced options behind an *"Advanced"* toggle or filter panel.
9. **Serial Positioning Effect** — place the most important navigation destinations at the beginning and end of a nav bar.
10. **Pattern repetition** — keep control shapes (pill vs. rounded rectangle), sizing, and interaction patterns consistent across screens.

## 6. Forms, Microcopy & Feedback

1. **Fewer fields, single column** — remove non-essential fields and stack inputs vertically with labels above each input so eye movement stays on a single axis.
2. **Avoid typing when a picker/slider works better** — use sliders, toggles, or presets for bounded ranges instead of raw text boxes when appropriate.
3. **Format hints & input masks** — show concrete format placeholders (`GameName#TAG`, `123 456`, `DD/MM/YYYY`) so users never guess the syntax.
4. **Descriptive search placeholders** — tell users *what* they can search (*"Search players, champions or items"*), not just *"Search"*.
5. **Clear, human button & dialog copy** — avoid vague *"OK"*, *"Cancel"*, *"Submit"*, or *"Next"*. State what happens (*"Create account"*, *"Keep data"*, *"Clear everything"*).
6. **Cut redundant verbs in nav/settings labels** — use *"Order history"* or *"Payment methods"* instead of *"View order history"* or *"Edit payment methods"*.
7. **Inline, actionable form errors** — place the error right next to the field, keep what the user typed, explain *what* went wrong and *how to fix it*, and pair color with an icon and text.
8. **Clear page error states** — never leave an infinite spinner on failure; state what failed and offer a direct **Retry** action.
9. **Show progress in multi-step flows** — display step indicators/progress bars and place dismiss/skip actions within easy reach.
10. **Skeletons over spinners for waits > 1s** — delay loading indicators slightly (`150–300ms`) so fast responses never flicker; for slower loads, show content-shaped skeletons so layouts do not jump.
11. **Fast, eased, optional motion** — use `150–300ms` transitions (`ease-out` on enter, `ease-in` on exit) and always honor `@media (prefers-reduced-motion: reduce)`.

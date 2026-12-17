# paulStack

My Claude Code skills. Built on 2026-10-26 from
[supermatt](https://github.com/svyatov/supermatt) and [tstack](https://github.com/t3dotgg/tstack).

## Setup

```powershell
.\install.ps1
```

This links every folder in `skills/` into Claude Code (`~/.claude/skills/`) and
Gemini (`~/.gemini/config/skills/`) as a junction. Edits in this repo apply right
away. Re-run it after adding or deleting a skill. It's safe to run again.

## The flow

```
brainstorm ──► grill ──► build ──► full-stop ──► (I confirm) ──► merged
                            │        ├─ proof
               diagnose ────┘        ├─ review  (adds a fresh reviewer when risky)
                                     ├─ pr
                                     └─ babysit CI + bots
```

| Skill | Say | Does |
|---|---|---|
| `brainstorm` | "brainstorm" | Throws out lots of different ideas, riffs on the ones I pick, saves to `docs/ideas/<topic>.md` |
| `grill` | "grill me" | Interviews me about a feature until it's settled, writes `docs/specs/<name>.md` |
| `build` | "build this" | Branch, small tested slices, proof, hand to `full-stop` |
| `diagnose` | "this is broken" | Reproduces the bug first, fixes it at the root. Short path for small bugs |
| `review` | "review this" | Built-in code-review, verify findings, fix the real ones. "Deep" adds a fresh reviewer |
| `full-stop` | "full stop", "ship it" | Proof, review, PR, babysit, then **asks me before merging** |
| `full-send` | "full send", "full autopilot" | Same, but merges by itself. Production only if I named it |
| `pr` | "file a PR" | 1 to 3 sentence PR that leads with the problem |
| `hillclimb` | "hillclimb", "council" | Blind judges score UI screenshots, fixes get built, repeat until the score levels off |
| `catch-up` | "catch me up" | Checks if an old thread still matters, then drops it or rebases and sums it up in 15 seconds |
| `ui-design-principles` | (automatic) | Checklist for building and polishing UI |
| `write-like-a-human` | (automatic) | Writes or rewrites text so it doesn't sound like AI (see its own README for sources) |
| `leaving-pr-comments` | (read as a file) | Format for GitHub comments posted for me. Switched off in the skill list on purpose |

Models for reviewers and judges come from "Model routing" in my global `CLAUDE.md`.

## Autopilot

`full-send` merges by itself when the gate passes, decides open questions, and
lists them at the end. Project release skills win for production: KDA's
`ship-changes` and the HOI4 mod's `release-mod`.

## Credits

Adapted from MIT-licensed work. Notices in `licenses/`:

- supermatt (Matt Pocock, Leonid Svyatov): `grill`, `build`, `diagnose`, `review`, `pr`
- tstack (Theo Browne): `full-stop`, `full-send`, `pr`, `review`, `catch-up`, `leaving-pr-comments`

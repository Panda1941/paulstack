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
brainstorm ──► grill ──► full-stop ──► (I confirm) ──► merged
                           ├─ build
              diagnose ──► ├─ proof
                           ├─ review  (adds a fresh Opus reviewer when risky)
                           ├─ pr
                           └─ babysit CI + bots
```

| Skill | Say | Does |
|---|---|---|
| `brainstorm` | "brainstorm" | Throws out lots of different ideas, riffs on the ones I pick, saves to `docs/ideas/<topic>.md` |
| `grill` | "grill me" | Interviews me about a feature until it's settled, writes `docs/specs/<name>.md` |
| `diagnose` | "this is broken" | Reproduces the bug first, fixes it at the root, then reports |
| `full-stop` | "full stop", "ship it" | Builds what's missing, proof, review, PR, babysit, then **asks me before merging** |
| `full-send` | "full send", "full autopilot", "merge it yourself" | Same, but merges by itself. Production only if I named it |
| `review` | "review this" | Built-in code-review, verify findings, fix the real ones. "Deep" adds a fresh reviewer |
| `pr` | "file a PR" | 1 to 3 sentence PR that leads with the problem. `comments.md` holds the format for GitHub comments posted for me |
| `hillclimb` | "hillclimb", "council" | Blind judges score UI screenshots, fixes get built, repeat until the score levels off |
| `catch-up` | "catch me up" | Checks if an old thread still matters, then drops it or rebases and sums it up in 15 seconds |
| `ui-design-principles` | (automatic) | My UI preferences and the AI-looking defaults to avoid |
| `write-like-a-human` | "write this as me", "this sounds like AI" | Writes public text in my voice, from a gitignored `voice.md` |

## Autopilot

- **"Autopilot"** means decide open questions yourself and list them at the end. It doesn't allow merging.
- **"Full send", "full autopilot" or "merge it yourself"** also allows merging.
- **Production** needs its own word ("to prod", "release", "publish"). Project release skills win there: KDA's
  `ship-changes` and the HOI4 mod's `release-mod`.

## Credits

Adapted from MIT-licensed work. Notices in `licenses/`:

- supermatt (Matt Pocock, Leonid Svyatov): `grill`, `diagnose`, `review`, `pr`, and the build step in `full-stop`
- tstack (Theo Browne): `full-stop`, `full-send`, `pr`, `review`, `catch-up`
- `write-like-a-human` started from [blader/humanizer](https://github.com/blader/humanizer),
  [lguz/humanize-writing-skill](https://github.com/lguz/humanize-writing-skill),
  [Aboudjem/humanizer-skill](https://github.com/Aboudjem/humanizer-skill),
  [brandonwise/humanizer](https://github.com/brandonwise/humanizer) and "The Humanizer" by Bhaskar Pandey

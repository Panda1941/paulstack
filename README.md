# paulStack

My Claude Code skills. Built on 2026-10-26 from
[supermatt](https://github.com/svyatov/supermatt) and [tstack](https://github.com/t3dotgg/tstack).

## Setup

```powershell
.\install.ps1
```

This links every folder in `skills/` into `~/.claude/skills/` as a junction.
Edits in this repo apply to Claude Code right away. Re-run it after adding a
new skill. It's safe to run again.

## The flow

```
brainstorm ──► grill ──► build ──► ship ──► (I confirm) ──► merged
                            │        ├─ prove
               diagnose ────┘        ├─ review  (escalates to review-loop / council when risky)
                                     ├─ pr
                                     └─ babysit CI + bots
```

| Skill | Say | Does |
|---|---|---|
| `brainstorm` | "brainstorm" | Throws out lots of different ideas, riffs on the ones I pick, saves to `docs/ideas/<topic>.md` |
| `grill` | "grill me" | Interviews me about a feature until it's settled, writes `docs/specs/<name>.md` |
| `build` | "build this" | Branch, small tested slices, prove, hand to `ship` |
| `diagnose` | "debug this" | Reproduce-first bug hunt, fix at the root |
| `prove` | "does it work?" | Evidence I can see: tests, running the app/game, before/after |
| `review` | "review this" | Built-in code-review, verify findings, fix the real ones |
| `ship` | "ship it" | Prove, review, PR, babysit, then **asks me before merging** |
| `pr` | "file a PR" | Title + body (summary, evidence, merge danger) |
| `vet-dep` | (automatic) | Checks a package is real before installing it |
| `review-loop` | "review loop" | One fresh reviewer agent, up to 2 rounds, until we agree |
| `council` | "council" | Several reviewer agents in parallel, one kind of bug each |

Reviewer models come from "Model routing" in my global `CLAUDE.md` (default: Haiku).

From tstack: `leaving-pr-comments` and `modernize`. `review-loop` (was `sol-loop`)
and `council` are rewritten to use Claude models only.

Also `write-like-a-human` (see its own README for sources).

## Autopilot

Add "autopilot" (or "full send") to the request and `ship` merges by itself
when the gate passes, deciding open questions and listing them at the end.
Project skills (like KDA's `ship-changes`) win for merging and deploying.

## Credits

Adapted from MIT-licensed work. Notices in `licenses/`:

- supermatt (Matt Pocock, Leonid Svyatov): `grill`, `build`, `diagnose`, `prove`, `review`, `pr`, `vet-dep`
- tstack (Theo Browne): `ship`, `pr`, `prove`, plus the unchanged tstack skills

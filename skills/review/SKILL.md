---
name: review
description: "Review a change since a base commit, verify each finding, and fix the real ones, escalating to a second model only for risky changes. Use when the user asks to review and fix a branch or diff, or when build, diagnose, or ship reach their review step."
argument-hint: "[base commit or PR number] [deep]"
---

# Review

Find what is actually wrong with the change and fix it, without letting review grow the PR.

## 1. Scope

The change is the diff from the base (given, else `git merge-base HEAD origin/<default>`) to the working tree. Know its intent: the spec, issue, or request.

## 2. Pick the depth

| Change | Review |
|---|---|
| Normal | Built-in `code-review` skill at `medium` on the diff. |
| Risky: auth, payments, data loss, migrations against live data, concurrency, security | `code-review` at `high`, then `sol-loop` for a second model's view if it is available. |
| The user said "deep" or "council" | `council` (three providers). |

Default to the cheapest row that fits. Do not fan out extra reviewers on a normal change.

## 3. Verify every finding

Check each finding against the code yourself before acting. Reviewers are often wrong.

- **Real bug in the intended case:** fix it with the smallest change. Prefer deleting or narrowing code over adding guards, options, or helpers. Add a focused test when there is a seam.
- **Wrong:** dismiss it with the evidence (`file:line`, test output).
- **Real but out of scope** (rare paths, small perf, extra compatibility, style): decline in one line and list it as a follow-up.
- **Fixing it would undo something the spec asked for:** ask the user, unless in autopilot. In autopilot, keep the spec and note the conflict.

Run the affected checks after fixes and commit them (`fix(scope): ...`). If fixes changed behavior, re-run `prove` on just what changed.

If the review grew the diff noticeably, cut back before finishing.

## 4. Report

The review's verdict, then one line per finding: `fixed in <sha>`, `dismissed: <reason>`, or `follow-up: <reason>`.

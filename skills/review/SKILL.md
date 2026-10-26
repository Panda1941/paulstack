---
name: review
description: Review a change and fix the real findings. Use when asked to review a branch or diff, or when build, diagnose, or ship reach their review step.
argument-hint: "[base commit or PR number] [deep]"
---

# Review

Find what is actually wrong with the change and fix it, without letting the review grow the PR.

The change is the diff from the base to the working tree. Use the base you were given, or `git merge-base HEAD origin/<default>`. Know what the change is for before you judge it: the spec, the issue, or Paul's request.

## Permissions

Asking for a review is permission to fix what it finds. You can do all of this without asking first:

- Edit files to fix real findings.
- Run tests, lint, typecheck, and the app to check a finding or a fix.
- Commit fixes to the current branch.

This does not cover pushing, opening a PR, or anything on the default branch. `ship` handles those.

## Steps

1. **Pick the depth.** Use the cheapest row that fits. Extra reviewers on a normal change cost time and mostly add noise.

   | Change | Review |
   |---|---|
   | Normal | Built-in `code-review` skill at `medium` |
   | Risky: auth, payments, data loss, migrations on live data, concurrency, security | `code-review` at `high`, then `review-loop` for a fresh reviewer's view |
   | Paul said "deep" or "council" | `council` (several reviewers, one lens each) |

2. **Verify every finding** against the code yourself before acting on it. Reviewers, human or model, are often wrong. Sort each one:
   - **Real bug in the intended case:** fix it with the smallest change. Prefer deleting or narrowing code over adding guards, options, or helpers. Add a focused test when there is a seam for one.
   - **Wrong:** dismiss it with the evidence, like a `file:line` or test output.
   - **Real but out of scope** (rare paths, small perf costs, extra compatibility, style): decline it in one line and list it as a follow-up.
   - **Fixing it would undo something the spec asked for:** ask Paul. In autopilot, keep the spec and note the conflict.
3. **Check and commit.** Run the affected checks after your fixes and commit them (`fix(scope): ...`). If a fix changed behavior, run `prove` again on just that part.
4. **Cut back.** Review loops grow a PR one cheap-looking fix at a time. If the diff grew noticeably, trim it before you finish.

## Examples

Finding: *"`load_game()` crashes when the save file doesn't exist."*

BAD

> ❌ Wrapped the loader in error handling, added a `fallback_save` setting, and wrote tests for five kinds of corrupt save files.

GOOD

> ✅ Confirmed: a new game calls `load_game()` before any save exists. Added an early return to defaults when the file is missing, plus one test for that case.

## Report

Give the verdict, then one line per finding: `fixed in <sha>`, `dismissed: <reason>`, or `follow-up: <reason>`.

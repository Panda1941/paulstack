---
name: review
description: Review a code change and fix the real findings, with a fresh reviewer for risky changes. Use when asked to review a branch, PR or diff, when Paul says 'deep review' or 'review loop', or when build, diagnose, or full-stop reach their review step.
argument-hint: "[base commit or PR number] [deep]"
---

# Review

Find what is actually wrong with the change and fix it, without letting the review grow the PR.

The change is the diff from the base to the working tree. Use the base you were given. Otherwise: for a PR, its actual base branch; locally, `git merge-base HEAD origin/<branch this work merges into>`. Know what the change is for before you judge it: the spec, the issue, or Paul's request.

## Permissions

Asking for a review is permission to fix what it finds. You can do all of this without asking first:

- Edit files to fix real findings, and commit the fixes to the current branch.
- Run tests, lint, typecheck, and the app to check a finding or a fix.
- Start the reviewer agents below.

This does not cover pushing, opening a PR, or anything on the default branch. `full-stop` handles those.

**Someone else's PR:** don't edit anything. Report the findings, and draft comments only if Paul wants them: short, say what's wrong, and hint at a direction instead of handing over the fix.

## Steps

1. **Pick the depth.** Use the cheapest row that fits. Extra reviewers on a normal change cost time and mostly add noise.

   | Change | Review |
   |---|---|
   | Normal | Built-in `code-review` skill at `medium` |
   | Risky (auth, payments, data loss, migrations on live data, concurrency, security), or Paul said "deep" or "review loop" | `code-review` at `high`, then a fresh reviewer (below) |

2. **Verify every finding** against the code yourself before acting on it. Reviewers, human or model, are often wrong. Sort each one:
   - **Real bug in the intended case:** fix it with the smallest change. Prefer deleting or narrowing code over adding guards, options, or helpers. Prove the fix. Keep a new test only if it would catch a bug a user or caller would notice.
   - **Wrong:** dismiss it with the evidence, like a `file:line` or test output.
   - **Real but out of scope** (rare paths, small perf costs, extra compatibility, style): decline it in one line and list it as a follow-up.
   - **Fixing it would undo something the spec asked for:** ask Paul. In autopilot, keep the spec and note the conflict.
3. **Check and commit.** Run the affected checks after your fixes and commit them (`fix(scope): ...`). If a fix changed behavior, run that behavior again.
4. **Cut back.** Review loops grow a PR one cheap-looking fix at a time. If the diff grew noticeably, trim it before you finish.

## Fresh reviewer

A reviewer with none of your context, who only reads. Use the review model from "Model routing" in Paul's `CLAUDE.md`, one reviewer per round, and wait for the result. It gets no history, so the brief must hold everything:

```
Review only. Do not edit, commit, push, comment on PRs, or start subagents.
Repo: <abs path> Base: <sha> Intent: <intent> Out of scope: <scope> Checks: <results>
See: git diff <base> [-- <paths>]; git status --short (read untracked files).
Read the surrounding code. Find bugs, broken callers, and mismatches with the intent.
Skip style unless it hides a bug. Flag code, tests, or guards the intent doesn't need.
Don't ask for permanent tests on narrow fixes that were proven another way.
blocker = the intended case is wrong. should = a real bug callers will hit. nit = the rest.
Reply:
VERDICT: APPROVE or CHANGES
S1 [blocker|should|nit] <file>:<line> <claim>. Fix: <suggestion>   (keep ids stable)
```

Don't edit the files while it runs. Handle its findings with step 2. Run a second round only if a `blocker` or `should` was fixed or is disputed: send a fresh reviewer the same brief, the change since round 1, and how each id ended (`S1 fixed: early return when the save is missing (a1b2c3d)`). Two rounds at most, unless Paul asks for more. If a finding is still disputed after that, show both sides in 2 lines each and let Paul decide. Running out of rounds is not approval.

## Example

Finding: *"`load_game()` crashes when the save file doesn't exist."*

BAD

> ❌ Wrapped the loader in error handling, added a `fallback_save` setting, and wrote tests for five kinds of corrupt save files.

GOOD

> ✅ Confirmed: a new game calls `load_game()` before any save exists. Added an early return to defaults when the file is missing, plus one test for that case.

## Report

Give the verdict, then one line per finding: `fixed in <sha>`, `dismissed: <reason>`, or `follow-up: <reason>`. If a fresh reviewer ran, name the model and the number of rounds.

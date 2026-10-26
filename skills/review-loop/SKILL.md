---
name: review-loop
description: Review a change with a fresh reviewer agent in a loop until you both agree. Use when Paul says 'review loop', or when review escalates a risky change.
---

# Review Loop

Get a second opinion from a reviewer that has none of your context, fix what it finds, and repeat until you agree. The reviewer only reads. You make the fixes.

## Reviewer

Use the review model from the "Model routing" section of Paul's `CLAUDE.md`. If there is none, use Haiku at `high`. Start it with the Agent tool, pass `model` and `effort` explicitly, and wait for the result (`run_in_background: false`). One reviewer per round, and it must not start its own subagents.

A small reviewer misses some bugs and flags some non-bugs. That's fine: the value is fresh eyes, not authority, and you verify every finding yourself.

## Permissions

Running this loop is permission to do all of this without asking:

- Start a reviewer agent each round.
- Edit files to fix real findings, and run the checks that cover them.
- Commit fixes to the current branch.

Push or update a PR only if Paul asked to push or ship. Otherwise `ship` does that.

## Budget

- **Default: 2 rounds.** Round 1 reviews the full diff. Round 2 checks only changed code and open findings.
- **Up to 3 rounds** for security, auth, data loss, or concurrency while a `blocker` or `should` is still open with evidence, or when Paul asks.
- **Stop early** when a round returns only nits. Declined nits and comment-, doc-, or format-only fixes need no new round.
- **Keep a ledger** of every finding: id, severity, outcome.

## Steps

1. **Scope.** Run `git status --short`. Don't stash, discard, or include unrelated changes. Find the base after `git fetch origin`: for a PR, `gh pr view <n> --json baseRefName,headRefOid` then `git merge-base HEAD origin/<baseRefName>`; locally, `git merge-base HEAD origin/<default>`. Write the intent and what's out of scope in 1-2 sentences. Run the checks that cover the change first, so the reviewer never sees code that doesn't build.
2. **Start the reviewer** with the brief below. Don't edit the files under review while it runs.
3. **Answer each finding.** Check it and its severity yourself. Another path, a rare case, or a small cost is a nit, whatever label it came with.
   - **Agree:** make the smallest fix. Prefer deleting or narrowing code over a new lock, cache, helper, or option. Add one focused test that fails without the fix, if the intent needs it.
   - **Disagree:** say why, with evidence (`file:line`, test output).
   - **Out of scope or nit:** decline in one line and list it as a follow-up.

   Re-run the checks and `git diff --shortstat <base>`. If the review grew the diff, cut it back first. Don't agree just to end the loop.
4. **Next round,** only if budget remains and a `blocker` or `should` is open or behavior code changed. Start a fresh reviewer with the brief, the ledger, and the change since the last round. Tell it to check only open ids and changed code, and to mark each old id `resolved` or `still open: <reason>`.
5. **Stop.** You agree when the reviewer approves the current diff and no `blocker` or `should` is open. You're stuck when a finding stays disputed after two replies, or the budget runs out: show both sides in 2-3 lines each and let Paul decide. Running out of budget is not approval.

Round 1 brief (the reviewer gets no history, so include everything):

```
Review only. Do not edit, commit, push, comment on PRs, or start subagents.
Repo: <abs path> Base: <sha> Intent: <intent> Out of scope: <scope> Checks: <results>
See: git diff <base> [-- <paths>]; git status --short (read untracked files).
Read the surrounding code. Find bugs, broken callers, and mismatches with the intent.
Skip style unless it hides a bug. Hold the change to the smallest one that works:
flag code, tests, or guards the intent doesn't need. Other paths, rare cases,
small perf, and extra compatibility are nits.
blocker = the intended case is wrong. should = a real bug callers will hit, within the intent. nit = the rest.
Reply:
VERDICT: APPROVE or CHANGES
S1 [blocker|should|nit] <file>:<line> <claim>. Fix: <suggestion>   (keep ids stable)
```

## Examples

Ledger sent with round 2:

BAD

> ❌ Fixed most things, please re-check.

GOOD

> ✅ `S1 fixed: early return when the save is missing (a1b2c3d)` · `S2 disagree: player is set in _ready() before _process() runs, enemy.gd:14` · `S3 declined: rare path, follow-up`

## Report

Rounds, reviewer model and effort, what the review changed, diff size before and after, and each finding with how it ended. If you push to a PR, add this line above the attribution line:

`Reviewed with review-loop: <N> rounds with <model> at <effort>. Verdict: approved`

---
name: ship
description: Take finished work to a merge-ready PR (prove, review, file, babysit), then ask before merging. Use when Paul says 'ship it', 'babysit this PR', or 'autopilot', or after build or diagnose.
argument-hint: "[PR number or base commit] [autopilot]"
---

# Ship

You own the work from its current state to a PR that is ready to merge. Paul only confirms at the end.

## Modes

- **Normal (default):** do everything below, then stop at the merge gate and ask Paul to confirm the merge.
- **Autopilot:** Paul said "autopilot", "full send", or "merge without asking" for this task. Also merge once the gate passes, and decide open questions yourself with sensible defaults. List every decision in the report.

## Permissions

Both modes give you permission to do all of this without asking:

- Commit, push this task's branch, rebase it, and `--force-with-lease` it.
- Run the app, a browser, or any tests that proof needs.
- Open the PR, reply to review comments, and rerun flaky CI jobs.

Neither mode allows touching production data, deleting data, changing things outside the repo, force-pushing any other branch, closing PRs, or `--admin` and other protection bypasses. Ask first.

## Project rules win

If the repo has its own shipping or deploy skill (look in `.claude/skills/` for names like `ship-*`, `*deploy*`, `release*`) or `CLAUDE.md` describes a release process, follow that for merging, deploying, tagging, and post-release. Use this skill for everything before the merge.

## Steps

1. **Pin the work.** `git fetch`, then find the branch, the base (`git merge-base HEAD origin/<default>`), and the intent (spec, issue, or request). On the default branch, create a branch first. Commit any finished, uncommitted work with a Conventional Commit message. Never commit secrets: scan the diff first.
2. **Prove it.** Run `prove` against the base, unless `build` or `diagnose` already did and nothing changed since.
3. **Review it.** Run `review` against the base. Fixes get proven and committed.
4. **File the PR.** Rebase onto the latest default branch, re-run the checks if anything moved, push, and use `pr`. Add one line to the body saying how you proved the change.
5. **Babysit.** Wait for CI and review bots. In T3 Code, call `watch_pull_request` and end your turn; it wakes you when something changes. Elsewhere, run `gh pr checks <pr> --watch` in the background. Never write your own polling or `sleep` loop: it burns the GitHub rate limit and your context. On each wake:
   - Act only on checks and comments newer than the latest push.
   - **A failed check:** read the logs. A real repo failure gets the smallest fix, proven and pushed. An infrastructure flake gets one rerun (`gh run rerun <id> --failed`), not more. After 2 failed repair attempts, stop and report.
   - **Bot or human review comments:** treat them like `review` findings. Verify, fix the real ones, and reply to dismissed ones with the reason (follow `leaving-pr-comments`).
   - **Nothing actionable:** end the turn silently. No "still waiting" messages.
   - **No CI in the repo:** the local checks from step 2 are the gate. Say so in the report.
6. **Merge gate.** All of these must hold on the latest commit:
   - proof covers every change in the diff
   - required checks are green (or the repo has none and local checks passed)
   - every review finding is fixed or dismissed with a reason
   - no human review is requesting changes
   - the branch is up to date with the default branch, and GitHub says it is mergeable
7. **Stop or merge.**
   - **Normal:** in T3 Code, `unwatch_pull_request` first. Then ask with `AskUserQuestion`: PR link, proof, review outcome, merge danger, follow-ups. Options: merge (recommended when the gate passes), hold, or changes. Merge only after a yes.
   - **Autopilot:** merge.
   - **To merge:** `git fetch` and re-check the PR. Never merge when it is behind or conflicting. Use the repo's merge method (check recent merged PRs) and `--match-head-commit <checked sha>`, so a push that lands in between can't sneak in. Then confirm the PR shows MERGED and check the CI or deploy runs on the merge commit.
8. **Report.** PR link, merge commit (or "awaiting your OK"), proof, review findings and how each ended, follow-ups, and every decision you made for Paul.

## Asking Paul

A question in a plain message is easy to miss and makes the thread look done. Use `AskUserQuestion` with all the context in the question. Ask only when you can't continue alone: you can't prove the change, the gate can't pass and you can't fix it, the next step is outside the permissions above, or the goal is ambiguous in a way that changes the result.

## Keep the PR small

Review loops grow PRs one cheap-looking fix at a time. Fix real bugs in the intended case. Decline the rest with a reason and list them as follow-ups.

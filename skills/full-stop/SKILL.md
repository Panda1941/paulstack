---
name: full-stop
description: Take a task, spec, or half-finished change to a proven and reviewed PR that is ready to merge, then stop and ask Paul. Use when Paul says 'full stop', 'ship it', 'get this PR ready' or 'babysit this PR'. If the project has its own release skill, use that for 'ship it'.
argument-hint: "[task, spec, PR number or base commit]"
---

# Full Stop

Own the work from wherever it is now to a PR that is ready to merge. Then stop.

## Permissions

Without asking: build the change, commit, push this task's branch, rebase it and `--force-with-lease` it, run the app, open the PR, reply to review comments, and rerun flaky CI jobs.

**Never merge,** turn on auto-merge, or push to the default branch before Paul says yes. Also ask before touching production data, deleting data, changing things outside the repo, force-pushing another branch, or closing PRs.

If Paul says "autopilot", decide open questions yourself and list them at the end. That is not permission to merge: only `full-send` merges.

## Project rules win

"The base branch" below is the branch this project merges features into: often `dev` or `develop`, not `main`. Follow the repo's `CLAUDE.md` and its own release skill for merging, deploying and tagging. Where a project pushes straight to its main branch without PRs, follow that, and skip the PR steps.

## Steps

1. **Finish the change.** `git fetch`, then find the branch, the base commit, and the intent (spec, issue, or request). On the base branch, create a branch first.
   - If it isn't built yet, build it in vertical slices: one behavior the user can see, done end to end, checked and committed before the next.
   - If the plan is vague in a way that changes the result, ask first, or run `grill` when there is a lot to settle.
   - Make the smallest change that meets the goal, and note unrelated problems for the report.
   - Scan the diff for secrets. Use Conventional Commit messages.
2. **Prove it.** Check every change since the base, as described in "Proof", unless that already happened in this session and nothing changed since.
3. **Review it.** Load the `review` skill and run it against the base. Prove and commit the fixes.
4. **File the PR.** Rebase onto the latest base branch, rerun the checks if anything moved, push, then load the `pr` skill and follow it. Add one line saying how you proved the change.
5. **Babysit.** In T3 Code, call `watch_pull_request` and end your turn. Elsewhere, run `gh pr checks <pr> --watch` in the background. Don't write your own polling loop. On each wake:
   - Act only on checks and comments newer than the latest push.
   - **A failed check:** read the logs. Fix a real failure, prove it and push. Rerun a flake once (`gh run rerun <id> --failed`). After 2 failed repairs, stop and report.
   - **Review comments:** verify each one, fix the real ones, and reply to the rest with the reason, in the format from `../pr/comments.md`.
   - **Nothing to do:** end the turn silently.
   - **No CI in the repo:** the local checks from step 2 count instead. Say so in the report.
6. **Check the gate.** All of these must hold on the latest commit:
   - proof covers every change in the diff
   - required checks are green
   - every review finding is fixed or dismissed with a reason, and no human review requests changes
   - the branch is up to date with the base branch, and GitHub says it is mergeable
7. **Stop and ask.** Call `unwatch_pull_request` in T3 Code first. Then use `AskUserQuestion` with the PR link, proof, review outcome and risks. Options: merge (recommended when the gate passes), hold, or changes. If a teammate merges PRs in this repo, just report that it's ready.

**After a yes:** `git fetch` and check the gate again. Merge with the repo's usual method and `--match-head-commit <checked sha>`, never `--admin`. Confirm the PR shows MERGED, then check any CI or deploy that runs on the merge commit.

**If Paul pushes back** on an open PR in a team repo, turn it into a draft first (`gh pr ready --undo`) so nobody merges it, and mark it ready again when it's resolved.

Ask earlier only when you're stuck: you can't prove the change, the gate can't pass, or the goal is unclear in a way that changes the result.

## Proof

Proof is evidence you saw in this session. "It compiles", a code read, or a green suite full of mocks is not proof. Use the most direct kind the change allows, plus the repo's own checks:

- **Before and after:** reproduce the original problem, apply the change, watch the same steps pass.
- **Run it the way the user meets it.** Web: click through it in a browser. CLI: run the command. Godot: run the scene. `godot --headless` only catches script errors, so list what Paul should playtest.
- **A focused test** that fails without the change.

Then try what breaks: empty or invalid input, the same action twice, a fresh start with no saved state, and one existing flow next to the change. "Saved" on screen is only a claim, so read back the file, row, or API response.

Repo rules about which tests to run win. Delete throwaway test scripts when done, and keep a new test only if it would catch a bug a user or caller would notice.

## Report

PR link and state, one line per check with its evidence, what you couldn't prove, review findings and how each ended, and follow-ups you left out to keep the PR small.

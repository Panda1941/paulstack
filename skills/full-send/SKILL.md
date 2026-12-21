---
name: full-send
description: Take a task end to end with nobody watching, including the merge, and report when it's done. Use only when Paul says 'full send', 'full autopilot' or 'merge it yourself'. Plain 'autopilot' is not enough. If the project has its own release skill, use that for shipping to production.
argument-hint: "[task, spec, or PR number]"
---

# Full Send

Take the task from wherever it is now to merged, without stopping for Paul.

## How

1. For a bug with no fix yet, load the `diagnose` skill and do that first.
2. Read `../full-stop/SKILL.md` and follow steps 1 to 6, including "Proof".
3. When its gate passes, merge instead of asking, the way its "After a yes" part describes. If the gate can't pass, don't merge.
4. Clean up: delete the merged branch and worktree, and stop the servers you started.

Skip proof or review only if Paul said so for this task, and say it in the report.

## Where it stops

A full send merges into the branch this project merges features into, such as `dev`. **It reaches production only if Paul named production** ("to prod", "release", "publish") for this task. "Ship it" doesn't count. Then use the project's own release skill in its autopilot mode. If merging into the only branch deploys to production, that counts as production too.

In a team repo, only go as far as a ready PR unless Paul explicitly said to merge it.

Still ask before deleting data, touching production data outside a normal deploy, changing things outside the repo, or getting around branch protection.

## Decisions

Decide everything else yourself: pick the smallest sensible option and write it down. If one part is blocked, finish the rest first and ask at the end. Commit finished slices so a usage limit loses nothing.

## Report

Start with whether it's merged and live. Then the PR link, the proof, the decisions you made for Paul, anything skipped or blocked, and what to look at first.

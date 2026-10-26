---
name: council
description: Review a change with several reviewer agents in parallel, each hunting one kind of problem. Use when Paul says 'council' or asks for a deep review.
---

# Council

Run several cheap reviewers in parallel, each looking for one kind of problem, then verify and fix what they find. Narrow reviewers find more than one reviewer looking for everything.

## Members

Use the council model from the "Model routing" section of Paul's `CLAUDE.md`. If there is none, use Haiku at `medium`. If Paul names members for this request, use those.

Three members by default, one lens each:

| Member | Looks for |
|---|---|
| Correctness | The intended case giving the wrong result: logic, wrong state, off-by-one, missing awaits or signals |
| Callers and regressions | Code that calls or depends on what changed and now breaks; existing flows next to the change |
| Edge cases | Empty, invalid, or huge input; the same action twice; cancelling halfway; a fresh start with no saved state |

For a risky change (auth, secrets, payments, data loss, concurrency), add a fourth: **Security and data**.

Start every member in one message with the Agent tool, so they run in parallel. Pass `model` and `effort` explicitly. Each brief gets: the repo path, base, diff command, intent, out of scope, that member's lens, and the rules from `review-loop`'s brief (read-only, severities, reply format), plus a score out of 10.

## Permissions

Calling a council is permission to do all of this without asking:

- Start the members, and a second round if one is needed.
- Edit files to fix real findings, and run the checks that cover them.
- Commit fixes to the current branch.

Push or update a PR only if Paul asked to push or ship.

## Steps

1. **Scope** the change like `review-loop` step 1.
2. **Start the members** in parallel.
3. **Merge the findings.** Drop duplicates, then verify each one yourself. Members report on narrow lenses, so they often flag the same line for different reasons. Keep the clearest version.
4. **Fix and decline** the same way as `review-loop` step 3.
5. **Second round,** only if a `blocker` or `should` was fixed or is disputed. Re-run just the members that raised them, on the open ids and the changed code. Two rounds at most, unless Paul asks for more.

## Examples

Reporting to Paul:

BAD

> ❌ The council found 14 issues. Here they are: (raw list from three members)

GOOD

> ✅ 14 raw findings, 9 after duplicates. Fixed 2 (wrong sort order in `leaderboard.gd`, signal connected twice on scene reload). Dismissed 4 with evidence. Declined 3 as follow-ups.

## Results in the PR

If the work ends in a PR, add this section to the PR description, above the attribution line. Edit the description; don't post a comment. With no PR, put it in the final reply instead.

```markdown
## Council review

Rounds: 2 · Model: Haiku 5.5 at medium

| Member | Round 1 | Round 2 |
| --- | --- | --- |
| Correctness | 7/10 | 9/10 |
| Callers and regressions | 8/10 | 9/10 |
| Edge cases | 6/10 | 8/10 |
```

Members that didn't run in round 2 get `-`. If a member gives no score, write `no score`. Never invent one.

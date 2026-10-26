---
name: build
description: Implement a spec, issue, or settled plan in small tested slices, then hand off to ship. Use when Paul says 'build this' or 'implement the spec'.
argument-hint: "[spec path or issue] [autopilot]"
---

# Build

Turn a settled plan into working, proven code on a branch, then hand it to `ship`.

## Permissions

Asking to build is permission to do all of this without asking:

- Create a branch and commit to it.
- Edit the files the plan needs, and add tests.
- Run tests, lint, typecheck, the dev server, and the app or game to prove the work.

Ask first before deleting data, changing anything outside the repo, or going against a decision in the plan. Pushing and PRs belong to `ship`.

## Steps

1. **Pin the plan.** Read the spec, the issue (`gh issue view <n> --json title,body,comments`), or the decisions settled in this conversation. If the plan is vague in a way that changes the result, run `grill` first instead of guessing, because a wrong guess means building it twice. In autopilot, pick the smallest reasonable option and record the decision. Read the repo's `CLAUDE.md` / `AGENTS.md`: its conventions win over this skill.
2. **Branch.** Record `git rev-parse HEAD` as the base. Never work on the default branch: create one named by the repo's convention (default `feat/<kebab-name>` or `fix/<kebab-name>`).
3. **Build in vertical slices.** A slice is one behavior the user can see, done end to end. Don't write all the tests first and then all the code: a finished slice proves the design works before you build more on top of it. For each slice:
   1. If there is a good seam to test it (a public function, an endpoint, a scene's script API), write one test that fails for the right reason, then the minimum code to pass it.
   2. If there is no sensible seam (UI feel, game juice, glue code), build it and prove it by running it instead (see `prove`).
   3. Run the affected tests plus lint and typecheck on changed files. Hand the check runs to the model the routing table names.
   4. Commit the slice with a Conventional Commit message (`feat(scope): ...`) once the repo's checks pass.
4. **Prove.** Run `prove` against the base commit and the plan. Fix every fail with a test first when there is a seam, commit, and re-prove only what the fix touched.
5. **Hand off.** Continue straight into `ship` with the base commit and the plan, in the same mode (normal or autopilot). If Paul only asked to build, stop and report what was built, the commits, the proof, and the decisions you made.

## Keep it small

Make the smallest change that does the job. No speculative options, extra abstraction, or "while I'm here" refactors: every extra line is something to review and maintain. Note unrelated problems for the report instead of fixing them.

Before adding a dependency, follow `vet-dep`.

## Examples

Slicing "add a dash ability":

BAD

> ❌ Slice 1: every dash test. Slice 2: input, movement, cooldown, VFX, sound, and UI all at once.

GOOD

> ✅ Slice 1: pressing dash moves the player a fixed distance (test on `Player.dash()`). Slice 2: the cooldown blocks a second dash (test). Slice 3: VFX and sound, proven by running the scene.

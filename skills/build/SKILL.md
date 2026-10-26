---
name: build
description: "Implement a feature or change from a spec (docs/specs/*.md), an issue, or what was settled in this conversation: branch, build in small tested slices, prove it, then hand off to ship. Use when the user says 'build this', 'implement the spec', or asks to go from plan to working code."
argument-hint: "[spec path or issue] [autopilot]"
---

# Build

Turn a settled plan into working, proven code on a branch, then hand it to `ship`.

## 1. Pin the plan

Read the spec, the issue (`gh issue view <n> --json title,body,comments`), or the decisions settled in this conversation. If the plan is vague in a way that changes the result, run `grill` first instead of guessing. In autopilot, pick the smallest reasonable option and record the decision.

Read the repo's `CLAUDE.md` / `AGENTS.md` and follow its conventions over this skill.

## 2. Branch

Record `git rev-parse HEAD` as the base. Never work on the default branch: create one named by the repo's convention (default `feat/<kebab-name>` or `fix/<kebab-name>`).

## 3. Build in vertical slices

A slice is one behavior the user can see, done end to end. Not all tests first, then all code.

For each slice:

1. If there is a good seam to test it (a public function, an endpoint, a scene's script API), write one test that fails for the right reason, then the minimum code to pass it.
2. If there is no sensible seam (UI feel, game juice, glue code), build it and prove it by running it instead (see `prove`).
3. Run the affected tests plus lint/typecheck on changed files.
4. Commit the slice with a Conventional Commit message (`feat(scope): ...`) once the repo's checks pass.

Keep it the smallest change that does the job. No speculative options, extra abstraction, or "while I'm here" refactors. Note unrelated problems you find for the report instead of fixing them.

Before adding a dependency, follow `vet-dep`.

## 4. Prove

Run `prove` against the base commit and the plan. Fix every fail with a test first when there is a seam, commit, and re-prove only what the fix touched.

## 5. Hand off

Continue straight into `ship` with the base commit and the plan, in the same mode (normal or autopilot). If the user only asked to build, stop and report: what was built, commits, proof, and decisions you made.

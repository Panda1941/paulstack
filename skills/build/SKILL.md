---
name: build
description: Implement a spec, issue, or settled plan in small tested slices, then hand off to full-stop. Use when Paul says 'build this' or 'implement the spec'.
argument-hint: "[spec path or issue] [autopilot]"
---

# Build

Turn a settled plan into working, proven code on a branch, then hand it to `full-stop`.

## Permissions

Asking to build is permission to do all of this without asking:

- Create a branch and commit to it.
- Edit the files the plan needs, and add tests.
- Run tests, lint, typecheck, the dev server, and the app or game to prove the work.

Ask first before deleting data, changing anything outside the repo, or going against a decision in the plan. Pushing and PRs belong to `full-stop`.

## Steps

1. **Pin the plan.** Read the spec, the issue (`gh issue view <n> --json title,body,comments`), or the decisions settled in this conversation. If the plan is vague in a way that changes the result, run `grill` first instead of guessing, because a wrong guess means building it twice. In autopilot, pick the smallest reasonable option and record the decision. Read the repo's `CLAUDE.md` / `AGENTS.md`: its conventions win over this skill.
2. **Branch.** Record `git rev-parse HEAD` as the base. Never work on the default branch: create one named by the repo's convention (default `feat/<kebab-name>` or `fix/<kebab-name>`).
3. **Build in vertical slices.** A slice is one behavior the user can see, done end to end. Don't write all the tests first and then all the code: a finished slice proves the design works before you build more on top of it. For each slice:
   1. If there is a good seam to test it (a public function, an endpoint, a scene's script API), write one test that fails for the right reason, then the minimum code to pass it.
   2. If there is no sensible seam (UI feel, game juice, glue code), build it and prove it by running it instead (see "Proof").
   3. Run the affected tests plus lint and typecheck on changed files. Hand the check runs to the model the routing table names.
   4. Commit the slice with a Conventional Commit message (`feat(scope): ...`) once the repo's checks pass.
4. **Prove.** Check every change since the base commit against the plan, as described in "Proof". Fix every fail, commit, and re-prove only what the fix touched.
5. **Hand off.** Load the `full-stop` skill, or `full-send` on autopilot (Skill tool, or read `../full-stop/SKILL.md`; don't work from memory), and continue with the base commit and the plan. If Paul only asked to build, stop and report what was built, the commits, the proof, and the decisions you made.

## Proof

Proof is evidence you saw in this session. "It compiles", a code read, or a green suite full of mocks is not proof. Use the most direct kind the change allows, plus the repo's own checks:

1. **Before and after:** reproduce the original problem, apply the change, watch the same steps pass.
2. **Run it the way the user meets it.** Web: click through it in a browser. CLI: run the command. Godot: run the scene. `godot --headless` only catches script errors, so list what Paul should playtest.
3. **A focused test** that fails without the change.

Then try what breaks: empty or invalid input, the same action twice, a fresh start with no saved state, and one existing flow next to the change. "Saved" on screen is only a claim, so read back the file, row, or API response.

Repo rules about which tests to run win. Delete throwaway test scripts when done, and keep a new test only if it would catch a bug a user or caller would notice. Report one line per check with its evidence, and say plainly what you couldn't prove.

## Keep it small

Make the smallest change that does the job. No speculative options, extra abstraction, or "while I'm here" refactors: every extra line is something to review and maintain. Note unrelated problems for the report instead of fixing them.

Before adding a dependency, open the project's own repo or docs and use the install command from there.

## Examples

Slicing "add a dash ability":

BAD

> ❌ Slice 1: every dash test. Slice 2: input, movement, cooldown, VFX, sound, and UI all at once.

GOOD

> ✅ Slice 1: pressing dash moves the player a fixed distance (test on `Player.dash()`). Slice 2: the cooldown blocks a second dash (test). Slice 3: VFX and sound, proven by running the scene.

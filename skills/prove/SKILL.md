---
name: prove
description: Prove a change works with evidence you saw yourself. Use before calling any change done, before a PR, or when asked 'does it work?' or for a QA pass.
---

# Prove

Proof is evidence you observed in this session: command output, a reproduction, a screenshot. "It compiles", a code read, or a green suite full of mocks is not proof that the user's experience works.

## Permissions

Asking to prove a change, or running any skill that calls this one, is permission to use whatever proof needs, without asking first:

- Run the app, the game, a dev server, or a headless run.
- Drive a browser, take screenshots, and read back files, saves, or API responses.
- Run any test, lint, typecheck, or build command in the repo.

If a project file says to ask before one of these methods, this permission replaces that rule for the proof. Rules about *how* to test still apply: use the commands and fixtures the project names. This does not cover production systems or real user data.

## What counts, best first

1. **Before and after.** Reproduce the original problem, apply the change, and watch the same reproduction pass.
2. **Run it the way the user meets it.** Web app: open it and click through the change. CLI: run the command. Game: run the scene or project and check what the player sees.
3. **A focused test** that fails without the change and passes with it, when the project has a test setup and the behavior has no test yet.
4. **The repo's own checks**: whatever CI runs, or `CLAUDE.md` / `README` names (build, lint, typecheck, tests). With no CI, run them locally.

Use the most direct one the change allows. Usually that is 4 plus one of 1 to 3.

## Finding the commands

Read `CLAUDE.md`, `AGENTS.md`, `README`, `package.json` scripts, `.csproj`, `Makefile`, and `.github/workflows` before guessing. A project-level skill that runs or verifies the app wins over this one.

| Stack | Checks |
|---|---|
| Web / TypeScript | The `package.json` scripts (`build`, `lint`, `test`, `typecheck`). For UI changes, run the dev server and drive it in a browser. |
| C# / .NET | `dotnet build`, and `dotnet test` on the test project. |
| Python | The project's runner (`pytest`, `uv run pytest`). |
| Godot | A test addon in `addons/` (GUT or gdUnit4) with its command-line runner, as its docs describe. A headless run (`godot --headless`; check `godot --help` for the version's flags) catches script parse errors. Gameplay feel can't be proven headless: say so and list what Paul should playtest. |

## Checking more than the happy path

For each thing the change does, also try:

- empty, invalid, or huge input; the same action twice; cancelling halfway
- a fresh start with no saved state, and a restart after saving
- one existing flow next to the change, to catch a regression

A screen that says "Saved" only shows the claim. Read back the file, row, or API response to confirm the write.

## Independence

You grade your own work too kindly. For a non-trivial change you wrote, run the QA pass in **one** fresh subagent, using the QA model from the routing table. Give it the diff, the request, and this skill, and tell it to find where the change breaks without editing files. One subagent, not a swarm.

## Report

One line per check: what you ran or did, pass / fail / blocked, and the evidence (an output excerpt or a file path). Then:

- **Not proven**: what you couldn't check and why (needs a device, real data, a human playtest).
- **Verdict**: Proven, Proven with gaps, or Fails.

If you can't find any way to prove a change, say so and ask. Don't call it done.

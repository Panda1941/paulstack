---
name: diagnose
description: Find and fix the root cause of a bug, crash, or slowdown by reproducing it first. Use whenever Paul reports something broken, even casually ('this shit busted', 'doesn't work', 'why is it crashing', 'it's still broken', a screenshot of an error), not only on 'debug' or 'diagnose'.
---

# Diagnose

Don't guess. Build a signal that goes red on this bug, then let it lead you to the cause. Guessed fixes often hide the symptom and leave the bug.

## Pick the size

- **Small:** you can see the cause in the first minute or two. Reproduce it, fix it at the source, run the same steps again, done. Skip the rest of this skill.
- **Full:** the cause isn't clear, the bug is flaky, or a first fix already failed. Use all the steps below.

Redact secrets in anything you show (`<REDACTED>`).

## Permissions

Asking to diagnose is permission to do all of this without asking:

- Run the code, tests, dev server, and app or game locally, as often as the loop needs.
- Add temporary logs, test harnesses, and fixtures, and run `git bisect`.
- Write a regression test, fix the bug, and commit both.

Ask first before touching production, real user data, or anything outside the repo. Pushing and PRs belong to `full-stop`.

## Steps

1. **Build a feedback loop.** This is most of the work. You need **one command** you have already run that:
   - drives the real code path and checks the exact symptom Paul reported (not just "didn't crash")
   - gives the same verdict every run (for flaky bugs: a high, known reproduction rate)
   - runs in seconds, without a human

   Ways to get one, roughly in order: a failing test at the closest seam; a `curl` against the dev server; a CLI run with a fixture; a headless browser script; replaying a captured payload; a throwaway harness that calls the broken function; a loop over random inputs; `git bisect run` between a good and a bad commit; diffing old and new versions.

   For Godot, a small test (GUT or gdUnit4) or a headless script that loads the scene and checks its state usually works. If the bug only shows in play, write exact steps for Paul to run.

   If you truly cannot build a loop, stop. Say what you tried and ask for access, logs, or a recording. Theories without a loop waste Paul's time.

   Before trusting the loop, rule out the environment: right branch, dependencies installed, no stale build output. If uncommitted work could reach the code, test with it stashed too.
2. **Reproduce and shrink.** Watch it go red with the symptom Paul described, not a nearby one. Then cut inputs, steps, and config one at a time until every remaining piece is needed.
3. **Hypothesize.** List your assumptions and mark each verified or assumed. Find similar code that works and list every difference. Then write **3 to 5 ranked hypotheses**, each with a prediction: "if X is the cause, changing Y makes it go away." Show the list to Paul, then keep going without waiting.
4. **Instrument.** Change one variable at a time. Prefer a debugger, then targeted logs tagged with a unique prefix like `[DBG-a4f2]` so cleanup is one grep. You're done when you can state the chain from trigger to symptom with a `file:line` and an observed value at each step.
5. **Fix at the source.** Record `git rev-parse HEAD`. Turn the minimal repro into a regression test first, if a seam exists that exercises the real pattern. Then fix where the bad value first appears, not where it shows up. Only the fix, no refactor in the same change. Re-run the original loop.

   If a fix fails, revert it and go back to step 3. After 3 dead hypotheses or failed fixes, stop and tell Paul what pattern you see: it's likely a design problem, a wrong mental model, or an environment difference.
6. **Clean up.**
   - The original repro passes, the regression test passes, and the full suite passes.
   - Every `[DBG-` tag and throwaway harness is removed.
   - The commit message names the cause that turned out true.

   Then load the `full-stop` skill if Paul wants it shipped. Otherwise report the cause, the fix, and the proof.

## Examples

Where the fix goes:

BAD

> ❌ The health bar showed -20, so I clamped the bar's value to 0.

GOOD

> ✅ Health goes negative in `take_damage()` (`player.gd:41`), which subtracts without a floor. Fixed it there, where the bad value first appears.

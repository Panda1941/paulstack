---
name: diagnose
description: "Find and fix the root cause of a hard bug, crash, flaky behavior, or performance regression with a reproduce-first loop. Use when the user says 'debug this' or 'diagnose', or reports something broken, throwing, failing, or slow and the cause is not obvious."
---

# Diagnose

Do not guess. Build a signal that goes red on this bug, then let it lead you to the cause.

Redact secrets in anything you show (`<REDACTED>`).

## 1. Build a feedback loop

This is most of the work. You need **one command** you have already run that:

- drives the real code path and checks the user's exact symptom (not just "didn't crash")
- gives the same verdict every run (for flaky bugs: a high, known reproduction rate)
- runs in seconds, without a human

Ways to get one, roughly in order: a failing test at the closest seam; a `curl` against the dev server; a CLI run with a fixture; a headless browser script; replaying a captured payload; a throwaway harness that calls the broken function; a loop over random inputs; `git bisect run` between a good and a bad commit; diffing old vs new versions.

For Godot, a small test (GUT / gdUnit4) or a headless script that loads the scene and asserts on state usually works. If the bug only shows in play, write exact steps for the user and ask them to run them.

If you truly cannot build a loop, stop. Say what you tried and ask for access, logs, or a recording. Do not theorize without a loop.

Before trusting the loop, rule out the environment: right branch, dependencies installed, no stale build output. If uncommitted work could reach the code, test with it stashed too.

## 2. Reproduce and shrink

Watch it go red with the symptom the user described, not a nearby one. Then cut inputs, steps, and config one at a time until every remaining piece is needed.

## 3. Hypothesize

List your assumptions and mark each verified or assumed. Find similar code that works and list every difference. Then write **3 to 5 ranked hypotheses**, each with a prediction: "if X is the cause, changing Y makes it go away." Show the list to the user, then keep going without waiting.

## 4. Instrument

One variable at a time. Prefer a debugger, then targeted logs tagged with a unique prefix like `[DBG-a4f2]` so cleanup is one grep. Done when you can state the chain from trigger to symptom with `file:line` and an observed value at each step.

## 5. Fix at the source

Record `git rev-parse HEAD`. Turn the minimal repro into a regression test first, if a seam exists that exercises the real pattern. Then fix where the bad value first appears, not where it shows up. Only the fix, no refactor in the same change. Re-run the original loop.

If a fix fails, revert it and go back to step 3. After 3 dead hypotheses or failed fixes, stop and tell the user what pattern you see (likely a design problem, a wrong mental model, or an environment difference).

## 6. Clean up

- original repro passes, regression test passes, full suite passes
- every `[DBG-` tag and throwaway harness removed
- commit message names the cause that turned out true

Then continue into `ship` if the user wants it shipped. Otherwise report the cause, the fix, and the proof.

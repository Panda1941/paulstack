---
name: diagnose
description: Find and fix the root cause of a bug, crash, or slowdown by reproducing it first. Use whenever Paul reports something broken, even casually ('this shit busted', 'it's still broken', a screenshot of an error).
---

# Diagnose

Reproduce the bug before you fix it. A guessed fix often hides the symptom and leaves the bug.

If the cause is obvious within a minute or two, reproduce it, fix it at the source, run the same steps again, and you're done. The rest is for unclear or flaky bugs, or when a first fix already failed.

1. **Get a check that goes red.** Find one command that drives the real code path, shows the exact symptom Paul reported, and runs in seconds. For flaky bugs, aim for a high, known reproduction rate. Rule out the environment too: right branch, dependencies installed, no stale build output, no uncommitted work in the way.
   - **Godot:** a small GUT or gdUnit4 test, or a headless script that loads the scene and checks its state. If the bug only shows in play, write exact steps for Paul to run.
   - **No way to reproduce it:** stop, say what you tried, and ask for access, logs, or a recording.
2. **Find the cause.** Change one thing at a time. Tag temporary logs with a unique prefix like `[DBG-a4f2]` so cleanup is one search. You're done when you can explain the chain from trigger to symptom with a `file:line` and an observed value at each step.
3. **Fix it at the source,** where the bad value first appears, with no refactor in the same change. Add a regression test if a sensible place for one exists. Rerun the original check.
4. **If a fix fails,** revert it before trying the next one. After 3 failed fixes, stop and tell Paul what pattern you see: it's likely a design problem, a wrong mental model, or an environment difference.
5. **Clean up.** Remove every debug log and throwaway script, and name the real cause in the commit message.

You can run anything locally, add temporary logs, and commit the fix without asking. Ask before touching production, real user data, or anything outside the repo. Redact secrets in anything you show.

Then report the cause, the fix, and the proof. Don't push or open a PR unless Paul asked to ship it. If Paul did, continue with `full-stop`.

---
name: catch-up
description: Get Paul back into an old thread, or clear it out if the work is no longer needed. Use when Paul says 'catch up' or 'catch me up'. Not for 'status update' on work that is still running.
---

# Catch Up

Get Paul back into flow on an old thread with as little reading as possible, or close it down if the work is no longer needed.

## Permissions

Asking to catch up is permission to do all of this without asking:

- Close this thread's own PRs and issues when the work is clearly obsolete, with a one-line reason.
- Comment on a teammate's PR that replaces ours.
- Rebase this thread's branch and push it with `--force-with-lease`.
- Stop processes and remove temporary resources this thread started.
- Settle the thread after a Drop.

Never merge anything, and never close a teammate's PR. If the repo's `CLAUDE.md` or Paul's memory says not to push or comment there, that wins.

For every GitHub comment, use the format in `../leaving-pr-comments/SKILL.md`. Read the file directly, because that skill may be switched off in the skill list.

## 1. Check if the work is still needed

Fetch `origin` and check against live GitHub and the branch this work merges into (often `dev` or `develop`, not `main`):

- Was our PR already merged or closed?
- Does the problem still exist there, or was it fixed, removed, or made irrelevant?
- Is a teammate already further along, with a merged fix or a more complete open PR?
- Is it still worth Paul's attention?

Choose **DROP** only when the evidence is clear. Choose **CONTINUE** when the work is still needed or it's a close call.

With no repo or no PR, check the files and the last state of the thread instead, and skip the GitHub steps.

## 2A. Drop

1. **Close** this thread's open PRs and obsolete issues. If a teammate's *open* PR replaces ours, leave the shared issue open for their PR to close.
2. **Notify.** In that case, comment on their PR: ours (link it) was closed in favor of theirs, and to tell Paul if theirs won't merge.
3. **Clean up** only what this thread started (dev servers, watchers, temp databases, branches), by its recorded handle: task ID, PID after checking its command line, or exact name. Never by port, process name, or pattern. Leave shared data and uncommitted edits alone and mention them. In T3 Code, call `unwatch_pull_request` if you were watching.
4. **Settle.** If everything above worked, call `t3_thread_organize` with `settle` as the last tool call in T3 Code, then give a short receipt. If anything failed, say what and leave the thread open.

## 2B. Continue

1. **Modernize the branch.**
   - Look at what changed on the base since the branch split off: changed APIs, deleted or moved code, new rules. A clean rebase doesn't prove the change still fits.
   - If the goal holds but the implementation no longer fits, stop before pushing and put the smallest rewrite in the summary.
   - Otherwise rebase onto the fetched base, compare with `git range-diff`, run the focused checks, and push with `--force-with-lease` against the head SHA from before the rebase.
   - If there are uncommitted edits, leave them untouched and rebase in a disposable worktree. With no PR yet, rebase locally and don't push.
2. **Summarize** in plain English, readable in 15 seconds. No commit logs, no diff walkthrough. Leave the thread open.
   - **What this is:** one sentence on the problem and why it still matters.
   - **Where it's at:** PR link, what's built, rebase result, CI and review state.
   - **What's left:** 1 to 3 bullets.
   - **Next step:** one action or one decision, with your recommendation first.

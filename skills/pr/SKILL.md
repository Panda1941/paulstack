---
name: pr
description: Write and file a short pull request that leads with the problem. Use when asked to open, file, or rewrite a PR, or when full-stop needs one.
---

# PR

## Permissions

Asking for a PR is permission to do all of this without asking:

- Push the branch, if it isn't on the remote yet.
- Open the PR, or edit the title and description of this branch's existing PR.

Don't close, merge, or retarget a PR without asking.

## Before filing

- Check whether a PR for this branch exists (`gh pr list --head <branch>`). Update it instead of opening a second one.
- Read the full diff against the base. Make sure it matches the goal and nothing unrelated slipped in.
- Scan the title, body, and diff for secrets and private details.

## Title

PR titles usually become commit messages, so follow the repo's convention (check recent merged PRs and `git log`). Say why the change matters, not how it works:

BAD

> ❌ `perf(server): negotiate permessage-deflate on the websocket`

GOOD

> ✅ `perf(server): cut websocket frame size by 70%+ with gzipping`

## Body

Use the repo's PR template if it has one. Otherwise keep it **1 to 3 plain sentences**: the problem from the user's side, the fix, and only what the code doesn't already say. This is the default for team repos and normal changes.

BAD

> ❌ Added `SaveMigrator`, bumped `SAVE_VERSION` to 3, moved inventory parsing into `inventory_loader.gd`, and updated 4 tests.

GOOD

> ✅ Players who updated lost their inventory because old saves didn't load. Old saves now upgrade on load.

GOOD

> ✅ Expired achievements can now be added or edited; past expiration dates are valid since you can earn something that has since expired.

Add a section only when it earns its place, each in a line or two:

- **Evidence:** how you proved it, when `full-stop` files the PR or a screenshot shows the change best.
- **Merge danger:** for migrations, data changes, or anything hard to undo. Say whether it can be reverted cleanly, and what could break for whom.

If Paul wants to open the PR personally, give the text in a code block and don't file it.

End the body with the attribution line the harness asks for, unless the repo or Paul's memory says no AI attribution.

## Filing

Write the body to a temp file, then:

```
gh pr create --base <branch it merges into> --head <branch> --title "<title>" --body-file <file>
```

Open a real PR, not a draft, so CI and review bots run. If GraphQL is rate-limited, use REST: `gh api repos/<owner>/<repo>/pulls -f title=... -f head=... -f base=... -F body=@<file>`.

In T3 Code, call `link_pull_request` with the PR URL right after creating it. For comments posted on Paul's behalf, use the format in `../leaving-pr-comments/SKILL.md`, read as a file.

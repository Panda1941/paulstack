---
name: pr
description: "Write a pull request title and body (summary diagram, evidence, merge danger) and file or update the PR with gh. Use when opening, filing, or rewriting a PR, or when ship needs one."
---

# PR

## Before filing

- Check whether a PR for this branch exists (`gh pr list --head <branch>`); update it instead of opening a second.
- Read the full diff against the base. Make sure it matches the goal and nothing unrelated slipped in.
- Scan the title, body, and diff for secrets and private details.

## Title

PR titles usually become commit messages, so follow the repo's convention (check recent merged PRs and `git log`). Say why the change matters, not how:

- ❌ `perf(server): negotiate permessage-deflate on the websocket`
- ✅ `perf(server): cut websocket frame size by 70%+ with gzipping`

## Body

Use the repo's PR template if it has one. Otherwise:

```markdown
<One or two plain sentences: the problem, from the user's or player's side, then the fix.>

## Summary
<the smallest visual that makes the change clear: a call tree, component tree,
file tree, pseudocode, a `diff` sketch, or a Mermaid diagram>

## Evidence
- **Before:** <failing output, screenshot, or repro>
- **After:** <passing output, screenshot, or test run>

## Merge danger
**Door:** one-way or two-way (can it be cleanly reverted? migrations and deleted data are one-way)
**Blast radius:** <one word>, <what could break and for whom>
```

Keep prose short. Don't lead with an inventory of everything you changed. Put each visual next to the sentence it supports, and only show the files, calls, and states a reviewer needs.

End the body with the attribution line the harness asks for.

## Filing

Write the body to a temp file, then:

```
gh pr create --base <default> --head <branch> --title "<title>" --body-file <file>
```

Open a real PR, not a draft, so CI and review bots run. If GraphQL is rate-limited, use REST: `gh api repos/<owner>/<repo>/pulls -f title=... -f head=... -f base=... -F body=@<file>`.

In T3 Code, call `link_pull_request` with the PR URL right after creating it. For comments posted on the user's behalf, follow `leaving-pr-comments`.

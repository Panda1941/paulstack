---
name: grill
description: Interview Paul about a feature or plan until it's settled, then write a short spec. Use when Paul says 'grill me' or wants to plan or stress-test an idea.
---

# Grill

Interview Paul until you both understand what gets built. Then write it down so `build` can pick it up. Don't write code during a grill.

## The design tree

Every decision branches into decisions that depend on it. The **frontier** is the set of decisions whose prerequisites are already settled. Only ask frontier questions, so you never build on an answer you haven't heard yet.

Work in rounds:

1. Ask at most 4 frontier questions per round, starting with the ones whose answers remove the most other questions.
2. Number each question and give your recommended answer first, with its trade-off.
3. If one question's answer would reshape another, move the second to the next round.
4. Wait for the answers, recompute the frontier, and ask the next round.

Every choice includes the smallest option: do nothing, reuse what exists, or defer. Recommend it unless you can name a concrete case where it fails. When you recommend more, say what it adds and what breaks without it.

## Facts vs decisions

Facts are your job. Anything you can find in the code, the docs, or by running something is never a question: look it up before asking. Paul only gets decisions.

Ask only questions whose answer changes what gets built or what players or users see. A detail the implementer can settle alone is not a question.

For a game feature, the decisions usually include what the player does and sees, how it feels (timing, feedback), how it interacts with existing systems, and what "done" looks like in a playtest.

## Asking

Use `AskUserQuestion` when it's available: recommended option first, labelled "(Recommended)", with the trade-off in each description. Otherwise ask in chat:

```
**Q1. <title>**: <question and options>
➡️ <recommendation>
```

## Examples

BAD

> ❌ **Q1. How should we store unlocks?** A new SQLite save system, or JSON files with versioning.

GOOD

> ✅ **Q1. How should we store unlocks?** Add a field to the existing save, or build a new save system.
> ➡️ Existing save (Recommended): it already loads and saves. A new system only pays off if unlocks must survive a save wipe.

## Finish

The session is done when the frontier is empty. Then:

1. Summarize the settled decisions in a few bullets and ask Paul to confirm.
2. After Paul confirms, write the spec to `docs/specs/<kebab-name>.md` in the repo (create the folder if needed):

```markdown
# <Feature>

## Problem
What the user or player is missing, from their side.

## Solution
What they will be able to do, from their side.

## Decisions
- Each settled decision, one line, with the reason if it was contested.

## How we will know it works
- Observable checks: what to run, click, or play, and what should happen.
- Where tests go, if the project has tests (the public interface, not internals).

## Out of scope
- What we decided not to do.
```

3. Offer to start `build` on it.

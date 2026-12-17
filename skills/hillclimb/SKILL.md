---
name: hillclimb
description: Improve a page's or app's UI in scored rounds, where blind judges grade screenshots and you build the fixes you agree with. Use when Paul says 'hillclimb', 'hill climb' or 'council', or wants a design scored and improved over several rounds.
argument-hint: "[page or screen] [rounds]"
---

# Hillclimb

Screenshot the UI, have a panel of blind judges score it, build the best of their ideas, and repeat until the score stops moving.

For a code review, use `review` instead.

## Permissions

Asking for a hillclimb is permission to do all of this without asking:

- Create a branch or worktree, and commit each round to it.
- Run the app locally and take screenshots.
- Start the judges each round.

Merging or pushing to a shared branch still needs Paul, unless the request says autopilot. Follow the project's own design rules and any past design decisions in memory: judges don't know them, so you enforce them.

## Setup

1. **Pin the target:** which page, which states (top, full page, opened, empty), and which widths. Use the project's main platform and theme.
2. **Write a screenshot script** once and reuse it, so every round shows the same states with the same data. Check that the shots are sharp and complete before spending judges on them.
3. **Pick the panel.** Three judges by default: Gemini Neon at medium, Opus at medium, Opus at low. Use whoever Paul names instead. If usage is tight, use Neon only.
4. **Default to 3 rounds** after the baseline, unless Paul gives a number.

## Each round

1. **Judge.** Start all judges in parallel, with fresh agents every round. They see screenshots only: no source code, no earlier scores, no target score, and no hint that the site is ours. Brief:

   ```
   You are a senior product designer on a review panel. Judge this UI from the screenshots only: <paths>.
   What it is and who uses it: <one line>. Facts that are not design flaws: <known data quirks>.
   Score 1-10: hierarchy, scannability, typography, spacing and density, color and contrast,
   consistency and polish, clarity, interaction design, overall.
   Then list your top 10 changes by impact. For each: what, where, and why it helps the user.
   ```

2. **Score.** The panel score is the mean of the three overall scores. Log it per round in a results file outside the repo.
3. **Choose.** Take each judge's top 3 and decide for yourself. Build the ones you agree with and note why you skipped the rest. If judges contradict each other or an earlier round, pick one answer and stop going back and forth on it.
4. **Build, check, commit, reshoot.**

## Stop

Stop when the rounds run out, or when two rounds in a row gain less than 0.2. Past runs levelled off around 7.2 to 7.4, and chasing 9.0 from there only moved things sideways. If it levels off, tell Paul which rule or layout would have to change to get further.

## Report

Show a before and after page (HTML, side by side screenshots), the score per round, what changed, and what you skipped and why. Stop the servers you started.

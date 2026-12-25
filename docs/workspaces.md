# Research and code need different folders

The rules agents follow are in [workspace-types.md](../skills/dfs-standards/workspace-types.md). This page explains them.

## The short version

Research produces **knowledge about a situation**, and a dated log holds that well. Code projects produce **software**, which already has better places for the same things: git for its history, tests for what's true, and specs and plans for what you meant. When a code project also keeps a research-style log, it ends up with several histories that disagree.

| | Research | Code | Artwork |
|---|---|---|---|
| Product | Findings, documents | Working software | Approved images and video |
| Unit of work | A topic folder | A plan | A pass |
| What happened? | `ledger/` | git log and plan notes | `ledger/` and numbered passes |
| Where are we? | `README.md` status card | `plans/README.md` | The latest pass |
| What's true? | Evidence in `output/` | Tests and the running app | Your approval |
| Usual failure | Loose files everywhere | Structural problems nobody planned | Copies instead of versions |

## Why a log suits research

- **Topics are independent.** A new session needs one folder, so it stays short.
- **The log is the product.** Running a check again is cheap. Working out why you ran it isn't.
- **Evidence doesn't change.** File it once and it stays right.

## Why it doesn't suit code

- **The code is the current state.** Notes about it go stale when it changes. "Export handles HDR now" in a log is a claim. A test is proof.
- **git already is a log.** A second one drifts away from it.
- **Work builds on itself.** What has to survive is what you decided, not what the agent did that day.

Keep a private log beside a code project only for things that must stay out of git, such as personal data.

## Artwork is a third kind

One of my projects drew graphics for videos and mixed all three. Its drawing code wasn't in git, so every round copied the source: 477 copies of one file, 72 of them different. Its `AGENTS.md` had become a status log. The fix was a simple split. **Code that draws is a code project, and what it draws is artwork.** Each round of artwork records the commit that made it.

## Choosing

1. Is the main output something you run? A code project.
2. Something you know or decide? Research, usually one new topic folder.
3. Something you look at and approve? Artwork.

Many ideas start as research and become a project once there's code you keep running. That's the moment to say "Set up this folder".

## How much to control

Control where things live, how work changes hands, when you're asked, and what must not be touched. Leave the inside of `src/` to the agent unless a review finds a real problem. Your attention is worth most in two places: the Decisions in a plan and the finished result.

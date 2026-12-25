---
name: dfs-direct-task
description: Working rules for implementing a request directly in a project when there is no plan file - verify the premise, keep the change small, leave a clean git trail, and escalate to a draft plan when the work turns out multi-step or decision-heavy. Use for ad-hoc fixes, tweaks and small features requested in chat rather than through plans/NNN.
---

# Direct task (no plan)

Most small changes don't need a plan. This skill keeps unplanned work safe and lets later sessions trace it. Read `../dfs-standards/SKILL.md` first. It holds the shared rules and the user's settings. Standards: `../dfs-standards/git.md` and `../dfs-standards/plans.md`.

## 1. Before changing anything
- Read `AGENTS.md`. Run `git status` and leave changes you didn't make alone.
- Read `plans/README.md`. If a plan is `in progress` and touches the same area, say so and ask before working around it.
- Verify the premise in the code. If the behavior already exists, partly exists or would conflict with the spec, say so first.
- Look for an existing approach in the repo and adapt it rather than inventing a new one.

## 2. Is this still a direct task?
Stop and recommend a plan when any of these is true:
- the initial estimate is about four commits or more, or the change touches several subsystems;
- it needs product decisions the spec doesn't settle (behavior, persistence, failure handling, UI states) and that are more than one or two quick questions;
- it's a refactor of a large class or file, or tests are tightly coupled to what will change;
- it changes data formats, settings files or release behavior.

Reassess scope and risk as you work. If only the commit count grows, follow the task-branch rule below. New scope or any risk above still warrants a plan.

To escalate, write a short `plans/NNN-topic.md` with Status `draft`. Fill Goal and Context from what you found, and list the open questions under Decisions. Add the plan to `plans/README.md`. Tell the owner it needs planning; the planner completes it and marks it `ready`. Don't implement the draft.

## 3. Doing it
- For a bug with a cheap local test, verify the expected failure before the fix and repeat after it. If it already passes, revisit the reproduction. Report both outcomes. For shared behavior, check a second caller where relevant.
- Ask the one or two questions that matter, each with a recommendation, then implement. For chat choices, number questions `Q1`, `Q2` and prefer one option per line, with `*` right after the recommended letter (`a* Keep the current behavior`, `b Change it`). The owner can reply `ok` or with an option ID such as `Q1b`.
- Make the smallest change that satisfies the request. Follow-ups go in your report, not into the diff.
- Run the smallest relevant checks. UI changes get a capture in `.scratch/YYYY-MM-DD-<topic>/` (`<topic>` a short lowercase slug) in the theme AGENTS.md names.
- Make one commit per independent change, with an imperative subject. Fold fix-ups to your own unpushed commit into it (`git commit --amend`, or `--fixup` plus autosquash) instead of adding "fix the fix" commits. If one purpose needs more than about three commits, work on a `task/<topic>` branch and squash-merge it into `main` as one commit when the owner is satisfied (`git.md` → Branches and squash merges). No AI attribution. Don't push, tag or release unless asked; the `dfs-push-version-tag` skill covers releases.
- Throwaway files go in `.scratch/`, never the root or app-owned folders.

## 4. Report
Report what changed (hashes), the checks run with results, follow-ups, and any rule you'd add to AGENTS.md (one line plus reason). The owner decides whether to add it.

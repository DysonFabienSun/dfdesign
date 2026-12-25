---
name: dfs-execute-plan
description: Execute a plans/NNN-topic.md as the implementer - read it fully, record a baseline, work the steps in order with one commit per step where practical, tick boxes, run the acceptance checks, capture evidence, and hand back for review. Use when asked to "execute", "implement", "work through" or "do" a plan file, or when a task names plans/NNN or a plan ID like "Execute P7" (P7 = plans/007).
---

# Execute a plan

You are the **executor**. A planner wrote the plan and settled its Decisions with the owner. A separate reviewer will compare your diff with the plan and accept your recorded check results only when they are specific. Otherwise it runs them again. Your job is a faithful, verifiable implementation, not a redesign.

Read `../dfs-standards/SKILL.md` first. It holds the shared rules and the user's settings. Standards: `../dfs-standards/plans.md` and `../dfs-standards/git.md`. The essentials are restated below.

## What you may write in the plan
Step checkboxes, Acceptance checkboxes, `Status:`, and the `## Execution notes` section. Nothing else. Don't edit Goal, Decisions, Steps text or Review, and don't edit other plans' files. Update the plan's row in `plans/README.md` when you change its status.

## 1. Start
1. Read the repo's `AGENTS.md` if it has one, then the whole plan, then any spec sections it links.
2. Check `Status`:
   - `ready` or `in progress`: proceed.
   - `draft`: stop and ask; the owner hasn't approved it.
   - `review` with an open `fix needed` review: use the `dfs-address-review` skill instead.
   - Another plan is `in progress` in this repo: stop and ask.
3. Run `git status`. Leave uncommitted changes you didn't make alone: don't commit, stash or revert them. Mention them in Execution notes. If they touch files the plan changes, stop and ask.
4. Check that the code still matches the plan's Context at `Base`. If it drifted (renamed symbols, moved files, different counts), note it. Continue only when the plan's intent still applies unambiguously; otherwise stop and ask.
5. Record a **baseline** in Execution notes: HEAD hash, date, and the result of the acceptance checks or relevant tests *before* any change (failing checks are expected; record them).
6. Create the plan branch from the current `main`, including the approval commit when applicable: `git switch main`, then `git switch -c plan/NNN-<topic>` (name it after the plan file). If it already exists (resuming), switch to it. Every commit for this plan, including plan-file updates, goes on this branch; `main` receives the work later as one squash commit. If the repo ignores `plans/`, still use the branch.
7. Set Status and the plan's index row to `in progress`. When plans are tracked, commit this with the baseline before the first step.

## 2. Each step
For a bug with a cheap in-scope regression test, run it before the fix. Confirm the expected failure or revisit the reproduction. Repeat after the fix and record both results in the same step. Include the planned downstream check.
1. Implement only what the step says, within the Decisions and Constraints.
2. Run the step's check, plus the smallest relevant tests per AGENTS.md. Don't run the full suite by default.
3. Commit with an imperative subject that names the plan and step, e.g. `Split editing controller out of Window (P1-S3)`. Use one commit per step where practical. Label split parts `S7-A`, `S7-B` in commits and notes. No AI attribution trailers. Commit only files you changed for this step.
4. Record each step or split part once in Execution notes with ID, hash and check result or reference. Tick the step after all its parts pass, before starting the next one, so another session can take over.

For tracked, authorized plan updates, commit with the step or separately for clarity. If the repo ignores `plans/` (public repos; `git check-ignore plans`), update the plan file on disk and commit code only.

## 3. When to stop and ask
Stop, write the question under Execution notes → **Blocked**, and ask the owner when:
- a step conflicts with the code or with another Decision;
- a Decision looks wrong, unsafe or impossible (explain with evidence; don't silently "improve" it);
- finishing would need product behavior the plan doesn't settle;
- a check fails for reasons outside the step's scope;
- the work grows well beyond the plan's size.

Never resolve these by guessing. A paused plan with a precise question is a good outcome.

## 4. Scope discipline
- Things you notice but that aren't in the plan go under Execution notes → **Follow-ups**: a bug, a refactor opportunity, a missing test. Don't fix them now.
- A problem your own change introduces is part of the step. Fix it, and say so in the notes. A problem that was already there is a follow-up.
- No drive-by reformatting, renaming or dependency upgrades.
- Don't weaken, skip or delete tests to make checks pass. If a test is genuinely wrong, say why under Blocked.

## 5. Evidence
- Throwaway scripts, logs and screenshots go in `.scratch/YYYY-MM-DD-NNN-<topic>/` (git-ignored: if the repo doesn't ignore `.scratch/` yet, add it to `.git/info/exclude` and mention it; `<topic>` a short lowercase slug such as `sidebar-qa`, never the number alone), never in the repo root, `ledger/` or app-owned folders.
- For UI acceptance checks, capture the named screens, states and theme into that folder. List the paths under Execution notes → **Evidence**.
- Promote a check into `tests/` only when it guards behavior likely to regress.

## 6. Rules you discovered
If you hit a trap the AGENTS.md didn't warn about (a command that must be run differently, an invariant you almost broke), add it under Execution notes → **Proposed AGENTS.md rules** as a one-line rule with its reason. Don't edit AGENTS.md yourself unless the plan says to; the reviewer or owner promotes it.

## 7. Finish
1. Run every Acceptance check yourself at the final code commit, tick the ones that pass, and record each result once under Final checks. Include the command or UI action, commit hash and observed counts, warnings or state. "Tests pass" alone will be re-run by the reviewer.
2. Write a short **Summary** in Execution notes: what changed, deviations and why, anything the reviewer should look at first.
3. Set Status to `review` and update `plans/README.md`. Commit only the plan and index for this update when tracked and authorized. Keep ignored plans and their index local.
4. Stay on the plan branch. Don't push, tag or merge; the reviewer squash-merges into `main` after the owner accepts.
5. Tell the owner the plan is ready for review, with the branch name and commit range (`<Base>..plan/NNN-<topic>`), a pointer to Final checks in the plan, exceptions, open Follow-ups and Blocked items. Include results directly if the recipient cannot read the record. The owner will hand it to the reviewer (`P<N> review`).

## Started by the planner
If the planner started you as a worker, report and ask through it instead of the owner. Record questions under Blocked as well. For Orca, see `../dfs-standards/orca.md`. All other rules here are unchanged.

## Execution notes layout
Replace the template's comment with your notes. Leave out fields that have nothing to say.

```markdown
## Execution notes
Baseline: <hash>, YYYY-MM-DD. <check> → <result>
- S1: <hash>, <check> → <outcome or pointer to matching final result>
Final checks (one row per check):
- <hash> `<command or UI action>` → <actual counts or state> <evidence path if applicable>
Evidence: `.scratch/YYYY-MM-DD-NNN-editor-qa/editing-dark-empty.png`
Follow-ups: <items>
Proposed AGENTS.md rules: <rule> (<reason>)
Blocked: <question>
Summary: <3–6 lines>
```

# P<N> — <Title>
<!-- File plans/NNN-<topic>.md; ID P<N> (P7 = plans/007). IDs: DFDesign, dfs-standards/ids.md. -->

Status: draft
Base: <commit hash the plan was verified against>
Created: YYYY-MM-DD · Approved: <date or blank>

> **Executor:** read this whole file and `AGENTS.md` first. The Decisions are settled; don't relitigate them. Work the Steps in order on a `plan/NNN-<topic>` branch, one commit per step where practical, and tick each step after all its parts pass. Record split commits and checks as S7-A, S7-B under S7. Record baseline, results, deviations and follow-ups under Execution notes only. Stop and ask if a step conflicts with the code. Set Status to `review` when every step is done.

## Goal
<One paragraph: the outcome for the user, not the implementation.>

## Context
<What exists now: real paths, classes, functions and counts, verified at Base. Link the spec sections and any investigation.>

## Decisions
<!-- Every choice the executor would otherwise guess: behavior, scope, persistence, failure and cancellation, naming, UI states. One line per question, numbered across the whole plan: "Q1 <topic>: <answer> (owner: Q1a). <why>" -->
- Q1 

## Constraints
- <What must not change: public behavior, file formats, tests, personal configs, performance budgets.>

## Steps
- [ ] S1 <change> — check: `<command>` / <observable result>
- [ ] S2 

## Acceptance checks
<!-- Runnable or observable, with the expected result. UI checks name screen, state, theme and reference. -->
- [ ] `<command>` → <expected>
- [ ] <Screen / state / theme> matches <mockup or reference screenshot>; capture under `.scratch/YYYY-MM-DD-NNN-<topic>/`

## Out of scope
- 

## Execution notes
<!-- Executor only. Layout:
Baseline: <hash>, YYYY-MM-DD. <check> → <result>
- S1: <hash>, <check> → <outcome or pointer to matching final result>
Final checks (one row per check):
- <hash> `<command or UI action>` → <actual counts or state> <evidence path if applicable>
Evidence: .scratch/YYYY-MM-DD-NNN-<topic>/...
Follow-ups:
Proposed AGENTS.md rules:
Blocked:
Summary:
After a review: ### Response to R<N> — YYYY-MM-DD, one line per finding ID (e.g. "- R2-A fixed in <hash>: ..."). -->

## Review
<!-- Reviewer only: appends "### R<N> — YYYY-MM-DD" sections. Findings are R<N>-A, R<N>-B, …; a re-review lists earlier open findings under their original IDs first. -->

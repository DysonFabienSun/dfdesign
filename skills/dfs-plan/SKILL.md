---
name: dfs-plan
description: Write a decision-complete plans/NNN-topic.md that another agent or session can carry out without the conversation, in a code project. Use when the user wants a feature, refactor or fix planned, specced or handed off to another agent, or says "write a plan", "finish P7", or answers its questions by ID ("ok", "Q1b").
---

# Write a plan

Read `../dfs-standards/SKILL.md` first. It holds the shared rules and the user's settings.

Standard: `../dfs-standards/plans.md`. Template: `../dfs-standards/templates/plan.md`. Index template: `../dfs-standards/templates/plans-index.md`.

## 1. Orient
- Read the repo's `AGENTS.md`, `plans/README.md`, `SPEC.md`/`specs/`, and any plan currently in progress. If one is `in progress`, say so. The default is to finish it before starting another.
- Record `git rev-parse --short HEAD` as Base and note `git status`. Uncommitted work belongs to someone else, so don't touch it.

## 2. Verify the premise
For shared contracts or saved data, trace a second consumer where one exists. Put its safety assumption in Context and a check that could disprove it in Acceptance checks. See `../dfs-standards/downstream-checks.md`.

Read the code involved. Check the user's description against it: say what already exists, what is partial, and where the request conflicts with the architecture. Measure the things that drive risk: file and class sizes, call sites, and how tightly tests are coupled to internals (count references). Use read-only tools and scratch under `.scratch/`. If the user already solved the same need in another project they point to, cite those files in Context so the executor adapts them instead of inventing an approach.

## 3. Make it decision-complete
When an interface choice is consequential, you can compare two designs against the same real caller and failure case. Record the chosen contract and trade-off in Decisions.

List every choice the executor would otherwise guess: behavior, scope, interactions, persistence, failure and cancellation, naming, UI states and theme. Resolve what the repo answers, then ask the user the rest as ID'd questions (`../dfs-standards/ids.md`). Number them across the whole plan. In chat, prefer one option per line under the question, with the star right after the recommended letter (`a* SQLite`, `b JSON`), so `ok` or `Q1b` answers it. Repeat until nothing consequential is left open. Record answers under Decisions as `Q1 <topic>: <answer> (owner: Q1a). <why>`.

## 4. Write the plan
- `plans/NNN-<kebab-topic>.md`, where NNN is the next unused three-digit number; its ID is `P<N>` (`P7` = `007`). Steps are `S1`, `S2`, …. Another session may be planning in the same repo: re-read `plans/README.md` and `plans/` for the next free number right before saving the new plan, and renumber if it was taken.
- Context cites real paths and symbols, verified at Base.
- Steps: about ten at most, one commit per step where practical (label split commits `S7-A`, `S7-B`), the app working after each, and each with its check. If it's bigger, split it into several plans and list the later ones under Ideas in the index as new `F` items.
- Acceptance checks: runnable commands with expected results, using the smallest relevant tests per AGENTS.md. UI checks name screen, state and theme, plus the rubric: the repo's layout guide, an approved mockup or a reference screenshot.
- Run each check command once against the current code. It should run, and fail only for the reason the plan fixes.
- Include Out of scope, plus the executor banner from the template.
- Status `draft`, or `ready` if the user already approved it in the same exchange. Add a row to `plans/README.md`. If that file is missing, create it from the template now, without the placeholder rows.
- If the project has no `AGENTS.md`, the plan can still go ahead. Tell the user, and offer `dfs-project-setup`.

## 5. Hand off
- Summarize Decisions and Acceptance checks. Point out any detail you settled yourself that the user hasn't seen. Apply chat overrides to recommendations (`ok`) or DFDesigner choices (`picks`). Record them. Both imply `go` once decisions are complete. If the user hasn't seen the plan yet, say so when you ask: `ok` approves it straight away, and they can ask to read it first. Respect a requested pause and ask only about remaining consequential gaps, including unresolved denials. A choice ID alone settles that choice. Without approval, ask for `go`. On approval set Status and the index to `ready` and fill in Approved.
- **Approval commits.** Approval includes committing the plan and index on main (`Add plan NNN: <title>`, no AI attribution). Stage only those files. If the owner withholds the commit or the repo ignores plans (`git check-ignore plans`), save locally without staging. Never force-add ignored files.
- **Relay** (the default): give the user the handoff line `Execute P<N>` (or `Execute plans/NNN-<topic>.md`) to send to the executor, which uses `dfs-execute-plan`. If the settings name the same agent for both roles, recommend a new session, so the plan is tested by a reader who hasn't seen this conversation.
- **Orca** (only when the settings say so): start the executor yourself as `../dfs-standards/orca.md` says.
- Never start a plan while another plan in the repo is `in progress`.

## Quality bar
Before marking a plan ready, check that a capable engineer who has never seen this conversation could execute it with no questions, and that a reviewer could judge the result from the Acceptance checks alone.

# Plans standard

Templates: `templates/plan.md`, `templates/plans-index.md`. IDs: `ids.md`. Skills: `dfs-plan` (write), `dfs-review` (verify).

## Roles
| Role | Who | Writes |
|---|---|---|
| Planner | The settings' planner (`dfs-plan`) | Everything except Execution notes and Review |
| Owner | The user | Anything; approves *ready*, accepts *done* |
| Executor | The settings' executor (`dfs-execute-plan`, `dfs-address-review`) | Step and acceptance ticks, Status, `## Execution notes` only |
| Reviewer | The settings' planner (`dfs-review`) | `## Review` sections, Status, index row |

The owner starts the executor with a one-line message, unless the settings choose Orca (`orca.md`). When one agent holds both roles, plan, build and review in separate sessions, so each starts from the files and not from memory.

## Lifecycle
`draft` → (owner approves) `ready` → (executor starts) `in progress` → (executor finishes) `review` → (review passes, owner accepts) `done`.
A failed review sets the status back to `in progress` with a list of findings, each with an ID (`R2-B`). `dropped` keeps the file, with one line explaining why.

## Rules
- For shared contracts and stored data, follow [downstream checks](downstream-checks.md). Trace a second consumer where one exists, test the assumption it relies on and record the result.
- One plan `in progress` per repo. Parallel work only across repos.
- **Decision-complete before ready.** Every behavior choice the executor would otherwise guess goes under Decisions: scope, interactions, persistence, failure and cancellation, naming, UI states.
- **Verified context.** Paths, symbols and counts cited in the plan are checked against the code at the Base commit.
- **Size.** About ten steps at most, roughly one executor session. Split anything larger.
- **Steps.** Aim for one working commit per step with a named check. If split, label parts `S7-A`, `S7-B` and record each hash and check under the original step.
- **Plan branch and squash** (`git.md` → Branches and squash merges): the executor creates `plan/NNN-<topic>` from the current `main`, after approval, before the first step. Commit code there. If plans are ignored, keep all plan and index updates local, including reviews and fixes. When the owner accepts, the reviewer sets Status to `done` on the branch, squash-merges it into `main` as one commit, and keeps the branch. Approval commits for the plan file stay on `main`.
- **Acceptance checks** are runnable commands with expected results, or observable states naming screen, state, theme and reference. "Looks good" is not a check. Prefer the smallest relevant tests (AGENTS.md verification rules).
- **Design work.** Name the layout guide, mockup or reference as the rubric, and list the screens and states to capture.
- **Refactors.** Measure test coupling first. If tests reach into internals, plan a facade or a test migration explicitly.
- **Approval.** Record chat recommendations (`ok`) or board choices (`picks`) with chat overrides. If decisions are complete, both imply `go`. Honor review-first requests and resolve any consequential gap before continuing. An option ID alone is a choice. Set the approved plan and index to `ready`. Commit these on main unless ignored or explicitly withheld. Require `accept` or explicit final acceptance of a passed review to merge.
- **Follow-ups** found during execution are recorded in Execution notes and become new plans, never scope creep.
- **Check results.** Record each final check once in Execution notes with its command or UI action, commit and observed result (counts, warnings, matches or state). Handoffs point to the record and summarize exceptions. The reviewer cites the check and hash and accepts such a result for a deterministic check when no code changed after it, and re-runs it when it is missing, vague, stale or contradicted, or the diff touches tests. The reviewer always runs the plan's review-specific checks itself.
- **Execution notes layout:** Baseline, one line per step or split part (hash, check, result or reference), Final checks, Evidence, Follow-ups, Proposed AGENTS.md rules, Blocked, Summary. Responses to a review go under `### Response to R<N>`, one line per finding ID.
- **IDs** (standard: `ids.md`): the plan is `P7` for `plans/007`; its Decisions are the planning questions `Q1`, `Q2`, …; its steps are `S1`, `S2`, …; reviews are `R1`, `R2`, …, and their findings are `R1-A`, `R2-C`. Ideas in the index are `F1`, `F2`, …. A re-review first lists every earlier open finding under its original ID with a status (`fixed`, `still open`, `waived by owner`), then letters its own new findings. The owner, responses, commits and handoffs refer to these IDs, e.g. `P7 fix R2-A R1-C, waive R2-B`.
- **Proposed rules:** the executor proposes AGENTS.md rules it discovered; the reviewer recommends, the owner decides, and the rule lands in its own commit.
- **Work without a plan:** executors follow `dfs-direct-task` and draft a plan for work expected to take about four commits or more, or when scope or risk warrants it. Extra commits alone during a bounded fix trigger the task-branch rule in `git.md`.
- **Numbering:** file names use three digits (`007-topic.md`); the ID drops the zeros (`P7`). Numbers are never reused. Plans are kept after `done`, because they are the project's design history.
- Investigation needed before planning (traces, environment) belongs in a research topic folder. Link it from Context.


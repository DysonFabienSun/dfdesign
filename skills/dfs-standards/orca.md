# Starting the executor through Orca

Use this only when `settings.local.md` says `Handoff: orca` and the session runs inside Orca (`ORCA_CLI_COMMAND` is set). Otherwise give the user the handoff line. Orca's `orchestration` skill holds the commands. Load it first, and follow it where it differs from this page.

- **Start:** check that the approved `ready` plan can be read in the worker's workspace, and stop if it can't. Write the brief to `.scratch/YYYY-MM-DD-NNN-dispatch/spec.md`: `Execute P<N> (plans/NNN-<topic>.md) with dfs-execute-plan. Report with worker_done: status, commit range, final evidence location, exceptions, Follow-ups, Blocked.` Then run `orca orchestration worker-start --environment local --agent <executor> --worktree current --spec-file <spec>` from the project's workspace, tell the owner it started and end the turn. Orca wakes the planner.
- **One worker per repo.** Never start a second one while the first is open.
- **Questions:** answer a worker's `ask` only from the plan's Decisions. Take anything else to the owner and record the answer in the plan.
- **Review:** on `worker_done`, run `dfs-review`. On `fix needed`, send the `must` IDs to the same worker: `orca orchestration send --to dispatch:<id> --subject "P<N> fix R<N>" --body-file <file>`, with `P<N> fix R<N>-<IDs> with dfs-address-review; report with worker_done` in the file. `should` findings wait for the owner. After two fix rounds without a pass, stop and ask the owner.
- **Acceptance is unchanged:** only the owner's `accept` marks a plan done.
- **As the worker:** follow Orca's preamble. Ask with its `ask`, record the question under Blocked and end the turn. Report with `worker_done`.

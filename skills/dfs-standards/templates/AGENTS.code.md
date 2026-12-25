# <Name> agent instructions

<!-- Template from DFDesign, dfs-standards/templates/AGENTS.code.md. Delete these comments and any line that does not apply. Target: under 80 lines. Rules only, no status or history (agents-md.md). -->

<One or two sentences: what the app is, platform, and the main constraint. No directory tour.> Product behavior: `SPEC.md`.

## Environment
- <Shell, e.g. "Use PowerShell 7 (`pwsh`) for shell commands.">
- <Package/env manager rule, e.g. "Use `uv` for environments, dependencies and running Python.">
- Run: `<command>` · Test one case: `<command>` · Lint changed files: `<command>`

## Project rules
<!-- Invariants a capable newcomer would violate. Add a rule when an agent actually trips or the owner decides something that must hold; delete rules that stop being true. -->
- <rule>

## Plans
- Planned work comes as `plans/NNN-topic.md`, indexed in `plans/README.md`. When executing a plan: read it fully, follow its Decisions and step order, work on a `plan/NNN-topic` branch with one commit per step where practical, record split parts (S7-A, S7-B) and tick the step when complete. Record baseline, results, deviations and follow-ups under `## Execution notes`. Set Status to `review` when done.
- Stop and ask when a step conflicts with the code or a Decision looks wrong. Do not expand scope; record follow-ups instead.

## Verification
- Run the smallest checks that cover the changed behavior. Do not run the full suite by default; broaden only when a failure or a concrete dependency requires it.
- Promote a check to `tests/` only when it guards behavior likely to regress. Use synthetic fixtures; keep personal data out of tests and git.
- <UI: how to launch for QA, which theme to capture, where screenshots go (`.scratch/`).>

## Scratch
- Put throwaway scripts, probes, logs, screenshots and fixtures under `.scratch/YYYY-MM-DD-<topic>/` (git-ignored), where `<topic>` is a 2–4 word lowercase hyphenated slug naming what is inside, led by the plan number when there is one (`2026-12-11-010-sidebar-qa`); a number alone is not a topic. The owner prunes `.scratch/`.
- Do not put ad-hoc files in the repo root or app-owned folders (<`cache/`, `build/`, ...>).

## Git
- Check `git status` before starting and before committing. Do not commit, revert or stash changes you did not make; report them.
- Small single-purpose commits with imperative subjects. <No AI attribution trailers.>
- Plans land on `main` as one squash commit when the owner accepts; the plan branch keeps the step history. Direct tasks: one commit per independent change, with fix-ups folded in.
- Do not push, tag, force-push or rewrite history unless asked.
<!-- Releases (if CI builds them): - Keep `Prepare vX.Y.Z release` commits limited to version files; tags are annotated and carry the changelog; CI builds artifacts, never build release ZIPs locally. -->

## Clarification
- Verify a request's premise against the code before non-trivial changes; say so when evidence contradicts it.
- Ask before choosing consequential product behavior the spec or plan does not settle, and offer a recommendation. For chat choices, use question IDs (`Q1`, `Q2`) and prefer one option per line (`a* Recommended option`, `b Other option`).

---
name: dfs-harness-audit
description: Read-only audit of an existing project or workspace against the DFDesign standards - AGENTS.md content and size, scratch leaks, git hygiene, plans and status files, oversized source files - producing findings and proposed changes. Use when the user asks to audit, check, tidy, clean up or health-check a project's structure, instructions or workflow.
---

# Harness audit

Read `../dfs-standards/SKILL.md` first. It holds the shared rules and the user's settings.

Standards: `../dfs-standards/` (workspace-types, agents-md, plans, git). This is inspection only. Propose changes and apply nothing without approval.

## Inventory
1. Type: code project, case workspace or production (`workspace-types.md`).
2. `git status`, branch, last commits, untracked files, and whether AGENTS.md, plans and specs are tracked.
3. Tree to depth 2 with sizes. Note the largest folders and anything in the root or app-owned folders that looks like scratch.

## Checks
| Area | Look for |
|---|---|
| AGENTS.md | Line count; sort each section into rule, procedure, status, history, tour or duplicate. Flag anything that isn't a rule, command, contract or pointer. Flag rules duplicated from the user's global instruction file beyond one line. |
| Status | Code project: `plans/README.md` exists and matches the plan files' Status lines. Workspace: topic READMEs exist and are current. App with an icon: its README shows the icon near the top. |
| Plans | More than one `in progress`; stale `review` items; unchecked acceptance checks on `done` plans. |
| Scratch | Throwaway scripts, logs or screenshots outside `.scratch/` or `output/`. Is `.scratch/` in `.gitignore`? |
| Git | Uncommitted changes nobody recorded (report them, don't touch them); large binaries tracked. Private repo: AGENTS.md or `plans/` ignored. Public repo (`gh repo view --json visibility`): AGENTS.md or `plans/` still tracked; propose the `git.md` → Public repos migration. |
| Code size | Top 10 source files by lines, and classes over ~1,000 lines. For each, count test references to its internals. |
| Duplication | Copied source trees or repeated identical files (hash-compare when suspected). |

## Output
- A findings table: ID (`A1`, `A2`, …; `../dfs-standards/ids.md`), area, evidence (with numbers and paths), proposed action, effort. The owner answers by ID: `go A1 A3, later A2`.
- Proposed text changes as drafts (e.g. a trimmed AGENTS.md). Status or history leaving AGENTS.md moves verbatim.
- Candidate plans for code-level debt (hand over to `dfs-plan` on approval).

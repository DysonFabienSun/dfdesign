---
name: dfs-cleanup
description: Find what can be deleted, archived or tidied in a project, workspace or any other folder, after learning what the folder is for, then remove only what the owner approves. Use when the owner asks to clean up, declutter, tidy or free space in a folder, or asks what can be deleted. For checking AGENTS.md, plans and structure against the standards without a cleanup, use dfs-harness-audit.
---

# Clean up a folder

Read `../dfs-standards/SKILL.md` first. It holds the shared rules and the user's settings.

The result is a folder that a person or an agent can open and understand. Freed space is a side benefit unless the owner asks for space. Read-only until the owner approves items by ID.

Standards: `../dfs-standards/` (`workspace-types.md`, `agents-md.md`, `plans.md`, `git.md`, `ids.md`).

## 1. Learn what it is
Do this before measuring anything.
1. Read AGENTS.md, the README or status card, the plan index, the latest ledger entry and any skill that drives the folder. Then read the code that writes and reads its data: paths, storage, cache and test fixtures.
2. Find every location. A project can keep code in one place, data in a research folder and skills in a third. "The main folder" may mean any of them. Say which ones you cover.
3. Classify each location with `workspace-types.md` and note the layout it should have.
4. Find work in progress: running plans, open jobs, reviews, running apps, other agents. List what it uses. That list is off limits.
5. Write three or four sentences: what the project does, how data flows through it, which folder holds the truth, what is in progress. If you can't, keep reading.

## 2. Inventory
- List the top two levels by eye first. Loose files, one-off folders and unexplained names in a main folder are findings even at 0 MB.
- Measure with `python -I -B "<this skill>/scripts/sizes.py" "<folder>"` (Python 3.8 or later). It is read-only and counts hard links once. `alone` is what deleting that entry frees. Plain folder totals overstate it.
- If sizes change between two runs, something is writing or deleting there. Find out what before continuing.
- Report large test output as soon as you see it, along with the test that leaves it behind.

## 3. Sort every entry by its role

| Role | Default |
|---|---|
| Originals, approved results, deliveries, live state, the only record of a delivered result | Keep |
| Input to code, tests or a skill | Keep, or change the reader first |
| Rebuildable cache | Delete only what nothing current uses. The rest comes back |
| Test output and scratch | Delete, and fix the test that leaves it |
| One-off scripts, prototypes, dispatch briefs, old boards, receipts, before-copies | Delete or archive once the work they served is closed |
| Duplicate or forwarding file | Keep one. Compare hashes and find who imports it |
| History: ledger, done plans | Keep |

- Search for each name in code, tests, scripts, skills, READMEs, plans and stored data. Code often builds paths from parts, so also search the parent folder and the name pattern.
- A mention in a ledger or a done plan is history and doesn't block deletion. A reader in code, a test or a skill does.
- No mention doesn't prove an entry is unused. An old date or a large size doesn't either. Open it or read what made it.
- Before calling something safe, name what would break. Check tests too: a reference export can look like an old trial.

## 4. Check how it reads to an agent
Deleting files doesn't fix a folder that is hard to understand. Check for:
- Status cards over about 30 lines, or holding history that belongs in the ledger.
- AGENTS.md, skills or docs that state the same rule twice, contradict each other, or describe a replaced workflow as current.
- Several entry points for one task, and pointers to files that are gone.
- File names that say when or by whom something was made instead of what it is, such as `p6test.py`.
- Plans with a stale status, and source files too large to read in one go.

Report these separately from deletions. For a full standards check run `dfs-harness-audit`. Code changes go to `dfs-plan`.

## 5. Report
1. Start with the sentences from step 1, so the owner can correct a wrong reading.
2. Give one table of proposals with IDs (`A1`, `A2`, …): what, why it is no longer needed, what breaks or is lost, space freed. Group by purpose, not size.
3. List what looks odd but must stay, each with its reason.
4. Recommend one set. The owner answers `go A1 A3`.

Keep it to what was checked and mark anything uncertain. If a later check contradicts an earlier suggestion, say so first. If the owner says the result misses the point, go back to step 1 instead of adding more items.

## 6. Apply
- Delete only approved IDs. Look at each target again right before, and stop if it changed or work in progress now uses it.
- Follow the folder's own rules on deletion. In a repository run `git status` first and leave other people's changes alone. Resolve full paths and never delete through a link or junction.
- In the same pass, fix live pointers to what was removed: README, skills, AGENTS.md. Leave ledgers and done plans as written.
- Run the project's smallest relevant check, and confirm the work in progress still opens.
- Record what was removed in the ledger, or in the commit for a code project. Report the space actually freed.
- If the clutter will return, propose the fix at its source.

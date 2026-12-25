---
name: dfs-project-setup
description: Wizard that starts a new project or workspace, or adds the working structure (AGENTS.md, plans, git, scratch, status files, folder conventions) to an existing folder. Use when the user wants to create, set up, bootstrap or scaffold a project, app, workspace or workflow, or to set up AGENTS.md or folder conventions for one. Accepts an optional writeup or existing notes.
---

# Project setup wizard

Read `../dfs-standards/SKILL.md` first. It holds the shared rules and the user's settings. Then start with the brief and the existing files. Use `../dfs-standards/workspace-types.md` to classify before loading other references.

## Modes
- **New:** nothing exists yet.
- **Existing folder:** an experiment or project already has files. Inventory it read-only first (`git status`, tree to depth 2, existing AGENTS.md, README and specs, largest folders). Add the structure *around* the existing work. Never move, rename or delete the user's files without explicit approval.

## Step 0: Take in what the user already wrote
- The user may paste a writeup, point to a file, or have notes, specs or an AGENTS.md in the folder. Read all of it first.
- Take answers to the questions below from it. Ask only about what is missing or contradictory.
- Keep the user's rules and decisions **in their words**, in the right file: rules in AGENTS.md, behavior in SPEC.md, intent in the plan's Decisions. Fix only ambiguity, and show the change.

## Step 1: Classify
It's a code project (the output is run), a research workspace (the output is knowledge, often just a topic folder in a workspace that already exists) or production (the output is approved artwork). Infer it from the writeup and confirm it in the first round of questions. If an existing workspace already covers it, say so and stop.

For a new structure, read `../dfs-standards/agents-md.md`. Read `git.md` for an existing or proposed repo, and both `git.md` and `plans.md` for code projects. Load only the templates you need from `../dfs-standards/templates/`: `AGENTS.code.md` for code, `AGENTS.workspace.md` for research.

## Step 2: Ask
Ask in rounds of up to four questions, using a question tool if the agent has one. Number them `Q1`, `Q2`, … so the user can answer `ok` or `Q1b` (`../dfs-standards/ids.md`). In chat, put one option on each line (`a* Create SPEC.md now`, `b Add it later`), with the star right after the recommended letter. Use the question tool's own way of marking a recommendation if it has one. Skip anything already answered, and make each question stand alone.

**Round A: identity**
1. Type (confirm the classification).
2. Name and location. Suggest a location from the settings.
3. Stack: language, UI toolkit, package manager. If the user has a similar project, suggest its stack and look at how it handles releases, settings and similar needs.
4. Scope of the first milestone, in one sentence.

**Round B: structure (code projects)**
1. Spec: `SPEC.md` now (recommended when behavior is already described), later, or a `specs/` folder.
2. Records: git and plans only (recommended), or also a git-ignored text-only `ledger/` for private data or personal paths.
3. Releases: built by CI from annotated tags, built locally, or none yet.
4. Remote repository: create a private one now, later, or never. Creating one sends the code to a server, so it needs this explicit yes. If it will be public, `.gitignore` gets `/AGENTS.md` and `/plans/` (`git.md` → Public repos).

**Round C: rules worth stating now (the user can choose several)**
Offer only rules that plausibly apply, drawn from the writeup. Examples: match the layout guide's fonts and spacing, run the smallest relevant tests, never overwrite personal config files, pin vendored sources, keep slow work off the UI thread. Anything else is added later, when an agent actually trips on it.

Production projects instead ask about the delivery format and destination, where the result will be seen, the user's own reference assets, and whether to start with a preview (recommended).

## Step 3: Propose, then wait
Show one compact proposal:
- the folder tree to create,
- the full AGENTS.md draft (under 80 lines), including the user's "My rules" from the settings that apply here, in their words. Agents that don't load a `dfs-` skill see only this file,
- the `.gitignore` lines, the first plan's title (if any), and the exact git and remote commands.

Write nothing until the user approves. Apply edits and show the proposal again if asked.

## Step 4: Scaffold
- Create only the approved files. A code project needs at least `AGENTS.md`, `README.md` (for users, a few lines, with the app icon near the top once it has one), `plans/README.md`, `.gitignore` and `.scratch/` (ignored), plus `SPEC.md` if chosen.
- Add a `CLAUDE.md` holding only `@AGENTS.md` unless the settings say it isn't needed.
- Run `git init -b main` and commit the scaffold as `Set up project structure`, only if approved in Step 3.
- Create a remote only on the explicit yes from Round B, for example with `gh repo create <name> --private --source . --push`. Check `gh auth status` first.
- Existing folder:
  - Add `.scratch/` and move nothing.
  - List stray scratch files as a proposal, not an action.
  - If an old AGENTS.md mixes status and rules, move the status and history **word for word** to `ledger/status-history.md` or `docs/history.md`, after approval.

## Step 5: First plan (optional)
If the first milestone is clear, continue with the `dfs-plan` skill to write `plans/001-<topic>.md`. If the user asked for both at once, put the setup proposal and the plan's questions in one message, numbered as one list.

## Step 6: Report
Report the files created, the commit hashes, the remote URL if there is one, and any choices left for later.

## Hard rules
- Don't build the app during setup. A plan starts once it is `ready`, as `../dfs-standards/plans.md` says.
- No push, tag, remote creation or deletion without an explicit yes.
- Everything written into the project is plain Markdown that any agent can follow.

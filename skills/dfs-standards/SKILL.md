---
name: dfs-standards
description: Shared rules, templates and user settings behind the other dfs- skills. Read it when another dfs- skill points here, or when the user asks to see or change their DFDesign settings. It does no work by itself.
---

# DFDesign standards

The other `dfs-` skills link here with `../dfs-standards/`. Keep all of these folders side by side.

## Settings
Read `settings.local.md` in this folder if it exists. It holds the user's choices: which agent plans and which builds, where projects go, and any rules of their own. If it's missing, use the defaults in `settings.example.md` and carry on. Don't stop to run setup.

When sources disagree, follow this order: the user's message, the project's `AGENTS.md`, `settings.local.md`, then these standards.

To change a setting, edit `settings.local.md` (copy it from `settings.example.md` the first time) and tell the user what changed.

## Language
- Reply, ask questions and write documents in the user's language, and translate the template text under the fixed headings. If a project already has real documentation or a commit history in another language, keep to that one for files and commits. A line or two doesn't count. The user's own rules decide first. Comments, test names and other text in code follow the language already used in that code.
- Keep these exactly as written, because other skills look for them: IDs (`P7`, `R2-B`), plan statuses (`draft`, `ready`, `in progress`, `review`, `done`, `dropped`), finding levels (`[must]`, `[should]`, `[note]`), verdicts, file names, and the section headings and field labels in the templates. The text under them is in the user's language.
- Commit subjects and messages quoted in the skills, such as `Add plan NNN: <title>`, are patterns. Write them in the project's commit language and keep the IDs. "Imperative" means the plain, direct form in that language.
- The one-word replies in `ids.md`, such as `ok` and `accept`, are shortcuts. The same thing said clearly in any language counts.

## Roles
- **Owner:** the user. Decides, approves plans and accepts results.
- **Planner and reviewer:** writes plans and checks the finished work.
- **Executor:** carries out an approved plan. It can be a different agent, or the same one in a new session.

## Files
| File | Read it for |
|---|---|
| `workspace-types.md` | Which kind of folder this is, and its layout |
| `agents-md.md` | What an `AGENTS.md` may hold |
| `plans.md` | Plan roles, statuses and rules |
| `git.md` | Commits, branches, merges, public repos |
| `ids.md` | Short IDs, one-word replies, how to ask questions |
| `downstream-checks.md` | Changes that could break a second consumer |
| `orca.md` | Starting the executor through Orca. Only when the settings say so |
| `templates/` | Starting points for `AGENTS.md`, plans, the plan index, status cards and `.gitignore` |

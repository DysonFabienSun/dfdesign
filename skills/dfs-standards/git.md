# Git standard

For code projects. The user's own rules and settings come first.

## Setup
- Run `git init` when the project is created, and put code (including rendering and tooling code) under git from day one. Copies of source trees are not versions.
- Ignore: `.scratch/`, environments, build outputs, caches, media, personal data and recordings, secrets. Start from `templates/gitignore.code`.
- Track `AGENTS.md`, `plans/`, `SPEC.md`/`specs/` and `DECISIONS.md` in private repos.
- Creating a GitHub remote is outward-facing. Do it only when the owner asks; default to `--private`.

## Public repos
- By default, ignore `/AGENTS.md` and `/plans/`. They hold internal notes and personal paths, and stay on disk without git history. If contributors' agents need the rules, track a cleaned `AGENTS.md` instead. `SPEC.md`/`specs/` and `DECISIONS.md` stay tracked unless the owner says otherwise.
- In a repo that ignores `plans/`, plan files are never committed: skip approval commits and plan-file commits, and commit code only.
- **Migration** (a repo that is, or is about to become, public): add `/AGENTS.md` and `/plans/` to `.gitignore`, run `git rm -r --cached AGENTS.md plans` (the files stay), and commit as `Stop tracking agent instructions and plans`. Earlier history keeps the old copies; rewrite it only if the owner asks.

## Every session
- Run `git status` before starting work and again before committing. Uncommitted changes you did not make belong to someone else (another agent or the owner). Do not commit, revert, stash or reformat them; report them.
- Make small, single-purpose commits. Imperative subject of 72 characters or fewer; the body explains *why* when it isn't obvious. One plan step is about one commit on the plan branch; one plan is one commit on `main` (Branches and squash merges).
- Add no AI attribution trailers (`Co-authored-by:` lines naming an AI tool, and similar) unless the settings or the project ask for them. Where a skill says "no AI attribution", this setting decides.
- Commit only what the task authorizes. Planner and reviewer commit plan files only; code commits belong to the executor.

## Branches and squash merges
`main` reads as one commit per finished change. Fine-grained history lives on branches.
- **Plans run on a branch** named `plan/NNN-<topic>`, created from the current `main` (including the approval commit when applicable) when execution starts. Step commits, review commits and fix commits all land there. Use a worktree (`git worktree add ../<repo>-wt/<branch> -b <branch>`) when two agents work in one repo.
- **On the owner's acceptance, the reviewer squash-merges** the branch: `git switch main`, `git merge --squash plan/NNN-<topic>`, then one commit. The subject is the plan title with its ID, e.g. `Recorder sources and Medal folder discovery (P38)`. The body lists the steps, the final review verdict and the branch name with its commit range. Acceptance approves this merge.
- **Keep the branch** after squashing so hashes recorded in the plan still resolve. Deleting it needs the owner's request, like any branch deletion.
- **Stay on `main`:** plan-approval commits (`Add plan NNN`, `Mark plan NNN ready`), release-preparation commits, and small direct tasks.
- **Direct tasks** land as one commit per independent change. Fold fix-ups to your own unpushed commit into it (`git commit --amend` or `--fixup` plus autosquash) instead of adding "fix the fix" commits. Plan work expected to need roughly four commits or more up front. If a bounded direct task unexpectedly grows past about three commits for one purpose without new scope or risk, use a `task/<topic>` branch and squash-merge it the same way.
- If the repo is shared with someone who reviews per-commit, or the owner asks to keep the detail on `main`, merge with `--no-ff` instead and read `main` with `git log --first-parent`.
- History already on `main` stays as it is. Never rewrite it to apply this rule.

## Never without an explicit request
Push, force-push, create or move tags, delete branches, rewrite pushed history, amend commits you did not make, publish releases. The squash merge of an accepted plan is pre-approved by the acceptance itself.

## Releases
- Release-preparation commits change only version files and the matching lockfile. Tags are annotated and carry the changelog. If CI builds the release files, don't build them locally as well.
- Procedure: the `dfs-push-version-tag` skill.

## Large files
Don't commit binaries over ~10 MB or generated media. Ask about Git LFS or release assets if the project genuinely needs them.

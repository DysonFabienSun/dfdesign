# Workspace types

Classify a place before you create or restructure it.

| | Research workspace | Code project | Production |
|---|---|---|---|
| Examples | Investigations, study, decisions | Apps, tools, scripts you keep running | Artwork, video graphics |
| Product | Findings, documents | Working software | Approved artwork and exports |
| Unit of work | Topic folder | Plan | Pass (one round of previews) |
| History | `ledger/` | git log and plan Execution notes | `ledger/` and numbered passes |
| Status | `README.md` status card | `plans/README.md` index | Latest review and status card |
| Truth | Evidence in `output/` | `tests/`, the running app | The owner's approval |

Decide by the main output. Something you run is a code project. Something you know or decide is research, and usually needs only a new topic folder in a workspace that already exists. Something you look at and approve is production. If it's unclear, ask.

## Research workspace

```text
<workspace>/
  AGENTS.md                 rules (templates/AGENTS.workspace.md)
  YYYY-MM-DD Topic/         one folder per topic
    README.md               status card, about 30 lines, overwritten (templates/README.status.md)
    ledger/YYYY-MM-DD.md    append-only, text only
    output/                 evidence: captures, exports, screenshots
    scripts/                scripts written for this topic (optional)
  ARCHIVE/                  rarely used topics, same layout
  Tools/                    shared tools
```

- Search the root and `ARCHIVE/` by keyword before creating a topic, and reuse existing folders.
- The ledger says what was done, what was found and what's next. Leave out "not performed" lines unless a reader would assume the action happened. Link files by relative path.
- Overwrite the status card at the end of each session.

## Code project

The location and folder name come from the settings.

```text
<repo>/
  AGENTS.md            rules only (agents-md.md)
  README.md            for users: the app icon if it has one, what it is, install, run
  SPEC.md | specs/     product behavior the owner decided (once behavior is non-trivial)
  plans/README.md      plan index and status board (templates/plans-index.md)
  plans/NNN-topic.md   plans (plans.md)
  DECISIONS.md         optional, append-only: date, decision, reason (for decisions outside plans)
  src/ tests/ ...      the language's usual layout, not prescribed
  .scratch/            git-ignored scratch: .scratch/YYYY-MM-DD-<topic>/  (<topic>: lowercase slug)
```

- No `ledger/` by default. If sessions produce records that must stay out of git, such as private data or personal paths, use a git-ignored, text-only `ledger/`.
- Folders the app owns (`cache/`, `build/`, `dist/`, `target/`, `data/`) are for the app and its scripts only.
- git from the start (`git.md`).

## Production

- Work in passes. Each pass is one round: build a preview, the owner reacts, the decision is written down. Keep earlier passes.
- Rendering code is a code project: under git, never copied per pass. A pass records the commit and parameters that made it.
- Go from reference to preview to the owner's decision to export. Default to a preview. Confirm the scope before any job longer than a few minutes.
- Assets the owner supplies are read-only and outrank ones you found.

## Mixed situations

- Research that serves a code project, such as a crash or an environment problem, gets a topic folder. Link it from the plan.
- A code project that grows artwork keeps it in a git-ignored subfolder or a separate production folder.
- An experiment that has become a tool the owner uses: run `dfs-project-setup` in existing-folder mode.

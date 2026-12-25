# <Workspace> guidelines

<!-- Template from DFDesign, dfs-standards/templates/AGENTS.workspace.md. Delete comments and lines that do not apply. -->

## Purpose and scope
<What this workspace is for, in two sentences. State what it is not, e.g. "not a source-code repository; repository workflows do not apply".>

## Topic folders
- One folder per topic, named `YYYY-MM-DD Descriptive Title`. Before creating one, search the root and `ARCHIVE/` by keyword and reuse an existing topic, archived or not.
- A topic root holds only `README.md`, `ledger/`, `output/` and optionally `scripts/`. Evidence and exports go in `output/`; scripts you write go in `scripts/`.
- `README.md` is the status card: goal, current state, open questions, key files, about 30 lines. Overwrite it at the end of each session.
- `ARCHIVE/` holds rarely used topics. The owner may move folders between the root and `ARCHIVE/` at any time.

## Ledger
- `ledger/YYYY-MM-DD.md`, append-only and text only. Record purpose, commands or tools, findings, errors, owner-authorized changes and next steps. Link larger files by relative path.
- Record what was done and found. Omit "not performed" lines unless a reader would otherwise assume the action happened.

## Working rules
- <Default authority, e.g. "Requests authorize inspection only; ask before changing the system.">
- Distinguish observations, hypotheses and recommendations. Verify the owner's diagnosis against evidence.
- Do not delete files without permission.

## Tools
- <Shared tools and how to load them.>

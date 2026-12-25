---
name: dfs-review
description: 'Independently verify work an executor did against a plans/NNN file - diff vs steps, verify acceptance checks (re-running only where it adds information), inspect UI against design references - and append a Review section with a verdict and findings with IDs (R2-B: review 2, finding B). Use when the user says the executor finished, asks to review/check/verify plan NNN, writes a plan ID with "review" (e.g. "P7 review", P7 = plans/007), or wants work verified before accepting it.'
---

# Review executed plan work

Read `../dfs-standards/SKILL.md` first. It holds the shared rules and the user's settings.

Standards: `../dfs-standards/plans.md`, `../dfs-standards/git.md` and `../dfs-standards/ids.md`. You are the judge, not the builder. If you wrote this code in the current session, say so and recommend a review from a new session or another agent. Do not fix code. Your output is a verdict and findings with stable IDs that the owner and the executor can refer to.

## 1. Gather
- Read the plan fully, including Execution notes (Baseline, Evidence, Follow-ups, Proposed AGENTS.md rules, Blocked, and any `### Response to R<N>`), earlier Reviews, and the repo's `AGENTS.md` if it has one. On a re-review, check every earlier open finding against its response first, by ID.
- The work is on the plan branch `plan/NNN-<topic>` (in its worktree if it has one); review there.
- Run `git status` and `git log --oneline <Base>..HEAD`. Then run `git diff <Base>..HEAD --stat`, followed by the full diff of the relevant files. Also note uncommitted changes and who likely made them. If uncommitted work is part of the plan, say the executor hasn't committed it yet.

## 2. Check steps against the diff
For each step, decide whether the diff does what the step and the Decisions say. Look for:
- Decisions silently changed.
- Steps ticked but not done.
- Stubs, TODOs, swallowed exceptions.
- Weakened, skipped or deleted tests.
- Changes outside scope.
- Scratch committed to the tree.
- New files in the repo root or app-owned folders.
- Structure that will hurt later, such as a class growing past ~1,000 lines or duplicated logic.

## 3. Verify the acceptance checks
For a shared contract or saved data, trace a second consumer in the actual code. Check the assumption protecting it using the evidence rules below. Flag any gap. A requested dfs-interrogate challenge is advisory and leaves the verdict here.
A claim like "tests pass" is not evidence. A recorded result is evidence when it names the command, the commit it ran at, and the actual output (counts, warnings, matches). Re-running an identical deterministic check on the same commit and machine adds no information, so spend the effort where it does.
- **Accept the recorded result** for a deterministic gate (format, lint, test suite, build) when it is recorded that way, ran at the current HEAD or only plan-file commits followed it, and nothing contradicts it.
- **Re-run it** when HEAD has code changes after the recorded run, the result is missing or vague, the diff touches tests or their fixtures, the check is flaky or environment-dependent, or the report contradicts the diff or another result.
- **Always run yourself:**
  - checks the plan wrote for review: `rg` searches, inventories, hash or file comparisons;
  - a targeted test of the riskiest change when the executor didn't run one.
  A check the executor never ran is new information; a repeat is not.
- On re-review, cite unchanged valid evidence by check and hash. Expand new results and failures. Record each check under **Checks run**, marked either as run by you, with its result, or as accepted from Execution notes, naming the commit it ran at. If a check can't run in this environment, say so explicitly.

## 4. Inspect UI work
- Launch the app the way AGENTS.md says (use the `run` skill if available).
- Prefer command-line flags or settings that open a screen or state directly. A tool that moves the owner's real pointer or keyboard needs their agreement first.
- Capture the named screens, states and theme into `.scratch/YYYY-MM-DD-pNN-review/assets/`, and copy in the executor's evidence captures you rely on.
- Compare them with the rubric the plan names: the layout guide, mockup or reference screenshot. Check counterpart consistency, alignment, typography roles, and the empty, disabled and hover states.
- Describe differences concretely ("title uses 13 px regular; Editing pane uses 14 px semibold"), not as taste.
- **Review sheet.** Whenever there are captures, build `.scratch/YYYY-MM-DD-pNN-review/sheet.html` so the owner sees everything on one page. It is the only top-level file, with images in `assets/`. It holds:
  - a kicker (`project · P<N> · R<N>`), a title with the verdict, and a short note on what was built and what is still open;
  - one section per screen and state, labelled with screen, state, theme and scale. The capture sits next to its rubric (the mockup or a crop of it), with the finding IDs for that state. Captures are shown at 1:1 device pixels, with wide ones in a horizontal scroll box rather than scaled down;
  - the checks left to the owner, at the end.

  If the `dfdesigner` skill is installed, check and show the sheet with it. Otherwise open the page yourself to check it and give the owner its full path.

## 5. Write the review
Append to the plan's `## Review`:

```markdown
### R<N> — YYYY-MM-DD
Verdict: pass | fix needed | blocked (reason)
Reviewed: <Base>..<HEAD hash>
Checks run:
- `<command>` → <result>                       (run by the reviewer)
- <check name>, accepted from Execution notes at <hash> (cite the result once by reference)
Earlier findings:            (re-reviews only: every finding still open after the last review)
- R1-A [must] fixed (<hash>), verified by `<command>`
- R1-B [must] still open: <what remains>
- R1-C [should] waived by owner
Findings:
- **R<N>-A** [must] <file:line — problem — expected>
- **R<N>-B** [should] ...
- **R<N>-C** [note] follow-up for a later plan
```

- **IDs:** `R` + this review's number, a hyphen, and a letter (`R2-A`, `R2-B`, …; after `Z`, `AA`). Never renumber or reuse an ID; an earlier finding keeps its original ID until it is fixed or waived. Don't restate an earlier finding as a new one. If it changed shape, keep the old ID and say what's left.

- For each Proposed AGENTS.md rule, recommend adopt, reword or reject in a `[note]`; the owner decides.
- `must` items block acceptance. `should` items are the owner's call. Add each `note` item to the plan index's Ideas as a new `F`, and mention the finding's ID.
- Set Status: `fix needed` → `in progress`; `pass` → stays `review` pending explicit acceptance (record `done` after the clean check below). Update the row in `plans/README.md`.
- On the plan branch commit only tracked, authorized plan and index updates (`Review P<N>-R<N>: <verdict>`, no AI attribution). Keep ignored files local. Never stage the executor's code. A pass awaits `accept` or equally explicit final acceptance. `ok`, `picks` and `go` alone never authorize this merge.
- **On acceptance, squash-merge** (`../dfs-standards/git.md` → Branches and squash merges). The owner's acceptance approves it; don't ask again. Run `git status` first and stop if the branch has uncommitted work. Then record `done` and update the index locally. Commit those changes only when tracked and authorized. Run `git switch main`, `git merge --squash plan/NNN-<topic>`, and commit once. The subject is `<Plan title> (P<N>)`. The body lists the steps in one line each, the final verdict (`Review R<N>: pass, accepted`) and `Branch: plan/NNN-<topic> (<Base>..<last commit>)`. No AI attribution. If `main` moved since Base and the squash conflicts, stop and ask. Keep the branch. If the repo's AGENTS.md says to merge with `--no-ff` instead, do that.

## 6. Report
For a pass, explain that `accept` marks the plan done and merges the plan branch where applicable. Give the user the verdict, the open `must` IDs with one line each, the `should` IDs awaiting their call, and the review sheet's full path. Don't make the owner open screenshots one by one. For fixes, give the handoff line for the executor: `P<N> fix R<N>` (its `dfs-address-review` skill). The owner may narrow it by ID: `P7 fix R2-AC, waive R2-B`.

If the work came from an Orca worker, send the fixes back as `../dfs-standards/orca.md` says. After two fix rounds without a pass, stop and ask the owner.

---
name: dfs-address-review
description: Act on a reviewer's findings in a plan - read the latest numbered review (for example, "### R2") in plans/NNN-topic.md, fix the [must] findings (and [should] findings the owner accepted) by their IDs (e.g. R2-A, R1-B), answer each ID, re-run checks and hand back for re-review. Use when asked to address, fix or respond to a review (e.g. "P7 fix R2-AC"), or when a plan's latest review says "fix needed".
---

# Address a plan review

You are the **executor** answering an independent reviewer. Read `../dfs-standards/SKILL.md` first. It holds the shared rules and the user's settings. Standards: `../dfs-standards/plans.md` and `../dfs-standards/ids.md`. The `dfs-execute-plan` skill's rules on scope, commits, evidence and stopping all apply here too.

## 1. Read
- Read `AGENTS.md`, the whole plan, your earlier Execution notes, and **only the latest** review (`### R<N>`). Its "Earlier findings" list carries anything still open from earlier reviews under their original IDs.
- Run `git status`. The same rule applies: never touch changes you didn't make. Work on the plan branch (`plan/NNN-<topic>`); switch to it if needed. Fix commits and any tracked plan update go there, never on `main`.
- If the request names IDs (`fix R2-AC, waive R2-B`), work on exactly those, and record waived ones as waived by the owner. Otherwise sort the open findings:
  - `[must]`: fix all of them.
  - `[should]`: fix only those the owner accepted, either in the review text, in a note after it, or in the request. If you're unsure, ask; don't guess.
  - `[note]`: no action. They are follow-ups.

## 2. Fix
- Fix each finding with the smallest change that satisfies the *expected* behavior the reviewer stated. If you disagree with a finding, don't fix around it. Explain with evidence in your response (below) and let the owner decide.
- Commit per finding or per small group, naming the IDs: `Address P7-R2-A, R2-B: <what>`. No AI attribution.
- Re-run the checks the finding concerns, plus the reviewer's failing commands. Refresh any UI evidence the finding cites. Record new results once under the response with command, hash and outcome. Cite that location and any exceptions in the handoff.

## 3. Respond
Add under Execution notes (don't edit the Review section):

```markdown
### Response to R<N> — YYYY-MM-DD
- R2-A [must] fixed in <hash>: <one line>. Check: `<command>` → pass
- R1-B [must] fixed in <hash>: <one line>. Check: `<command>` → pass
- R2-B [should] waived by owner / disagree because <evidence>
- R2-C [note] added to Follow-ups
```

## 4. Hand back
- Set Status back to `review` and update `plans/README.md`. Commit only the plan and index for this update when tracked and authorized. Keep ignored plans and their index local.
- Tell the owner which IDs were addressed (with hashes) and which weren't; give any disagreements and the handoff line for the reviewer: `P<N> review`.
- Don't push, tag or merge; the reviewer squash-merges into `main` after the owner accepts.
- If the planner started you as a worker, send this hand-back to it instead of the owner.

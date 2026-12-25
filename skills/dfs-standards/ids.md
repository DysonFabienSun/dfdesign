# IDs

Every item the owner may need to point at gets a short ID, so a message between agents can be a few characters long: `P7 fix R2-A R1-C, waive R2-B`. Use these IDs in chat, plans, reviews, design passes, audits and commit messages.

## Types
| ID | Names | Numbered within | Short | Full |
|---|---|---|---|---|
| `P` | a plan (`plans/NNN-*.md`) | project | `P7` | `P7` (= `plans/007`) |
| `S` | a plan step | plan | `S3` | `P7-S3` |
| `R` | a review, then a finding letter | plan | `R2-B` | `P7-R2-B` |
| `Q` | a question, then an option letter | message, plan or design pass | `Q1a` | `P7-Q1`, `D4-Q2b` |
| `D` | a design pass, then a revision letter | design subject | `D3b` | `sidebar D3b` |
| `F` | a follow-up or idea (backlog) | project | `F5` | `F5` |
| `A` | an audit finding | audit report | `A3` | `A3` (report named in context) |

## Grammar
- **Type letter + number.** Plan numbers drop leading zeros in IDs (`P7` is `plans/007`).
- **A hyphen joins separate things:** a container and its item (`P7-S3`), or a review and its finding (`R2-B`).
- **A letter attached directly to a number is an option or revision**, not a separate item: `Q1a` is option a of question 1; `D3b` is revision b of pass 3 (folder `03b-…`).
- **A step split into parts** uses a hyphen and capital letters: `S7-A`, `S7-B` (full `P7-S7-A`).
- **Several letters after one hyphen are several items:** `R2-ACD` means R2-A, R2-C and R2-D. There are no ranges.
- After `Z`, letters continue `AA`, `AB`, ….
- Accept any case and ignore spaces and dots when reading: `p7 r2b` = `P7-R2-B`. Always *write* the canonical form above.
- **Across projects**, prefix the project's short name: `shop P7`, `blog P2-R1-A`.

## Resolving short IDs
- An ID the owner has to find in DFDesigner is written with the pass's name, as the sidebar shows it: `Sidebar rail · D4`. Start the pass folder with that ID (`d04-sidebar-rail`).
- A bare ID refers to the current context: the plan being discussed, the design pass on screen, or the questions in your last message. If more than one match is plausible, ask, quoting the candidates' full IDs.
- **Records use full IDs.** Plans, `FEEDBACK.md`, ledgers, changelogs and commit messages write `P7-R2-B`, so the item can be searched for later. Chat may stay short.
- IDs are permanent. Never renumber, reuse or re-letter. A carried-over item keeps its original ID.

## Owner verbs
One word before the IDs. With no ID, a verb applies to the item in the current context.

| Verb | Meaning |
|---|---|
| `ok` | Take chat recommendations with any explicit overrides and proceed when settled |
| `go` | Approve and start: a plan becomes `ready`, a pass moves to the next step |
| `fix` | Act on these findings |
| `waive` | Accept as-is; record it as waived by the owner |
| `drop` | Abandon the item, keeping the record with one line why |
| `later` | Move to the backlog as a new `F` |
| `review` | Review (or re-review) the plan named |
| `picks` | Take the choices clicked on a DFDesigner board and proceed when settled |
| `accept` | Accept a passed review and authorize the plan merge |

Answers to questions are just the option IDs: `Q1a Q2c`. Free text after an ID overrides the options: `Q2 only on Windows 11`.

### Proceeding
Record the resolved choices. `ok` uses chat recommendations, `picks` uses the board, and `go` uses settled decisions. Explicit chat instructions override defaults. Both `ok, Q2b` and `picks, Q2 warmer` apply the override and advance without another go-ahead. An option ID alone answers only that question.

If a consequential dependency or interpretation remains open, ask only about that gap. Honor review-first and other limits. Otherwise continue the agreed work, including plan approval and dispatch where applicable. None of these shortcuts accepts a review, merges a plan, or grants unrelated permissions. After a pass require `accept` or equally explicit final acceptance.

### `picks`
This applies only when [DFDesigner](https://github.com/DysonFabienSun/dfdesigner) is installed. Its `dfdesigner` skill explains how to make and show a board.

`picks` answers a board's questions from the owner's clicks in DFDesigner: the `selections.yaml` next to the board in the current context (the pass on screen, or the board from your last message).
- Text after it overrides only the questions it names: `picks, Q2 warmer`. The chat reply always wins over the file.
- A question with no click takes the default (the option marked `data-rec`, which the board shows selected). Leaving it is usually a conscious choice, so count it as the owner's answer and don't ask again. If the board marks no default and you gave none in chat, the question is unanswered: ask.
- A question can hold typed text, saved as `Q2: { text: … }`, or `Q2: { option: b, text: … }` when an option was picked too. Text alone is the answer and replaces the default, like free text after an ID in chat. Text beside an option qualifies it. Text beside `deny` says what to do instead, so the question is settled. Quote the text when you repeat the answers: `D4-Q2 (typed: "warmer")`.
- An empty question that only has a text field has no default. It is unanswered: leave it open and don't guess. Hold back only the work that depends on it.
- A question marked `deny` (the owner right-clicked it: none of the options) is open. If the message does not say what to do instead, **do not proceed**; ask about that question. The owner may have forgotten to elaborate.
- Before acting, repeat the answers you read with full IDs and their source, e.g. `D4-Q1b (picked), D4-Q2a (default), D4-Q3 denied: what instead?`. Record them the same way (`owner: picks → D4-Q1b`).
- No `selections.yaml`, or more than one pass could be meant: ask instead of guessing.

## Asking questions
- Number questions `Q1`, `Q2`, …. In chat, put the question on its own line and prefer one option per line. Use lowercase letters and put `*` immediately after the recommended letter, as in `a* SQLite`. Use just the letter for other options, as in `b JSON`. Put the questions in a code block, as below, so the stars stay visible and the lines stay separate. With a question tool, use its native recommendation marker if available.
- The owner can reply `ok` to accept the marked recommendation or `Q1b` to pick another option.
- **While planning, questions continue the plan's numbering** (`P7-Q1`, `P7-Q2`, … across sessions), so answers land in Decisions under the same IDs. Elsewhere, numbering restarts at `Q1` in each message, and records use the full ID with its container.
- On a design board, every choice the owner makes is a `Q` with lettered options, shown on the board itself.
- Record each answer under its full ID, e.g. in a plan's Decisions: `Q1 storage: sqlite (owner: Q1a)`.

```text
Q1 Which storage should we use?
a* SQLite
b JSON
```

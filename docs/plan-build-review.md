# Plan, build, review

The rules agents follow are in [plans.md](../skills/dfs-standards/plans.md). Sources are in [references.md](references.md).

## The problem

One person can watch only so many things at once. The obvious answer is more agents working in parallel, but the evidence points the other way.

- **Agents that share a task do worse.** In CooperBench, pairs of coding agents succeeded about 30% less often than one agent doing both parts.
- **Parallel work breaks when it's joined.** Each agent's checks pass while the combined system fails (NP-Bench).
- **The step from plan to code loses information.** It's the main weak point when several agents write code together.
- **A separate judge helps.** Anthropic found that agents grade their own work too generously, especially design. Splitting building from judging made the biggest difference.

So the role worth adding is a **reviewer**, not more builders. Within one repository, work on one plan at a time. Different repositories can run in parallel.

## The loop

```text
 you: an idea
        │
        ▼
 planner: writes plans/NNN-topic.md  (draft)
        │        questions until nothing important is left to guess
        ▼
 you: approve  (ready)                                      ← you decide
        │
        ▼
 executor: builds it on a branch, notes what it checked  (review)
        │
        ▼
 planner: reviews ──► findings ──► executor fixes ──► reviews again
        │
        ▼
 you: accept  (done), merged as one commit                  ← you decide
```

In between, you don't need to watch.

## Why a file carries the work

- Both agents read it, and it outlives every session.
- It moves the hard thinking, the **Decisions**, to before the code exists, when changing your mind is cheap.
- **Acceptance checks** make "is it done?" checkable. "Looks good" isn't a check. "`pytest tests/test_export.py -k hdr` passes" is.
- The reviewer has something to judge against. Without that, a review is only an opinion.

## Why a plan becomes one commit

One of my projects reached 831 commits, and about a third were bookkeeping. Small commits help while work is under way: a bad step is easy to undo and each change is easy to read. On `main` they hide the question people ask of history, "when did this change, and why?" So the detail stays on the plan's branch, and `main` gets one commit named after the plan. The branch is kept.

## Who checks what

| Question | Who |
|---|---|
| Is the plan right? | You |
| Does the code do what the plan says? | Reviewer, from the diff |
| Do the checks pass? | Reviewer. Accepts a result that names the command, commit and output, and runs again anything vague, old or contradicted |
| Does it look right? | Reviewer, then you |
| Did anything else change? | Reviewer |
| Is it what you wanted? | You |

The reviewer doesn't fix code. That keeps its judgement separate from the work.

## With only one agent

The loop still works. Plan, build and review in separate sessions. A fresh session has to rely on the plan and the diff, not on its memory of writing them. That's weaker than a second model, but better than asking the session that built it whether it did well.

## How much to automate

Start by passing the messages yourself. It costs two short messages per plan and you see everything. If you run agents inside Orca, the planner can pass them for you. Good plans and good reviews matter more than faster handoffs, so automate the handoffs last.

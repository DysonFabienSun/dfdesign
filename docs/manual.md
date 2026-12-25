# Manual

What to say, and what happens. The phrases are examples. Say the same thing your own way, in any language.

## Who does what

| Who | Does |
|---|---|
| You | Have the idea, approve plans, accept results |
| Planner | Sets up projects, writes plans, reviews the work |
| Executor | Builds approved plans, fixes what the review found, handles small tasks |

The planner and executor can be two different agents, or one agent in separate sessions. They talk through the plan file, `plans/NNN-topic.md`. You pass one line between them.

## Start a project

1. Write down what it is, who uses it and what the first version should do. Rough is fine.
2. Say **"Set up a new project: <your notes>"**. The agent asks only what your notes don't answer. It shows the folders, the `AGENTS.md` draft and the git commands, and writes nothing until you approve.

For a folder that already has files, say **"Set up this folder"**. The agent looks first and moves nothing without your approval.

If you mainly want to find something out, you may not need a project. See [Research and code need different folders](workspaces.md).

## Build something

```text
You → planner    "Plan <change>"            asks Q1, Q2… and writes P7
You              "ok"                       ← you approve the plan
You → executor   "Execute P7"               builds it on its own branch
You → planner    "P7 review"                a verdict, with findings R1-A, R1-B…
  if something needs fixing:
You → executor   "P7 fix R1"                or "P7 fix R1-A, waive R1-B"
You → planner    "P7 review"
You              "accept"                   ← you accept, and it's merged as one commit
```

`ok` answers the questions and approves the plan in one go. To read the plan first, say "ok, but show me the plan before you start".

**When you approve the plan,** read the Decisions and the Acceptance checks. If those are right, the rest follows.

**When you accept the result,** read the verdict and the open findings. Then try the feature yourself.

If the executor stops with a question, answer it and tell it to continue. If the answer changes the plan, ask the planner to update it.

## Small things

Just ask. `dfs-direct-task` keeps small work small and stops to suggest a plan if it grows.

## Short replies

| Reply | Meaning |
|---|---|
| `ok` | Take the recommended answers and go ahead |
| `Q1b` | Choose option b for question 1 |
| `go` | Start |
| `fix R1-A` | Fix this finding |
| `waive R1-B` | Leave this one as it is |
| `later` | Put it on the ideas list |
| `drop` | Abandon it, but keep the record |
| `accept` | Accept the reviewed result and merge it |

The full list is in [ids.md](../skills/dfs-standards/ids.md).

## Look after a project

- **"Audit this project"** checks instructions, scratch files, git and plans without changing anything. You choose what to act on, by ID.
- **"What can be deleted in this folder?"** learns what the folder is for, proposes deletions by ID and removes only what you approve.
- When the executor hits a trap, it proposes a rule for `AGENTS.md`. The review says whether it's worth adding, and you decide.
- `.scratch/` in each project is yours to empty.

## With Orca

If you run agents inside Orca, say so during setup or set `Handoff: orca`. The planner then starts the executor and passes the findings on for you. You still approve the plan and accept the result.

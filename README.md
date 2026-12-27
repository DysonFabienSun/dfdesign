# DFDesign

<img src="assets/icon/dfdesign-256.svg" alt="DFDesign icon" width="72">

**English** · [简体中文](README.zh-CN.md)

**DFDesign is a set of skills that give your coding agent a steady way to work.** It plans before it builds, checks the work afterwards, and asks you only at the points that matter.

I built this for my own apps and put a lot of myself into it. Most of its rules are here because something went wrong once, or because I care how it's done. I left out what only makes sense for me, like my folder paths and the look of my apps.

```text
You      "Plan dark mode for my notes app"
Agent    checks the code, asks Q1 to Q3, writes plan P1
You      "ok"                                                  ← you approve the plan
You      "Execute P1"
Agent    builds it step by step on its own branch
You      "P1 review"
Agent    checks the result against the plan
You      "accept"                                              ← you accept the result
```

Only the plan and the result need your judgement. The plan is a file in your repository, so any agent or new session can pick it up.

## Why use it

- **You make the important choices before any code exists.** The agent asks what it would otherwise guess, with a recommended answer for each question.
- **What you decided stays decided.** The plan is a file, and the agent that builds it can't rewrite your decisions. If something doesn't fit, it stops and asks.
- **Someone checks the work.** The review compares the result with the plan and wants evidence. "Tests pass" isn't enough.
- **You can stop and come back.** Any new session, or a different agent, can carry on from the files.
- **It isn't only for code.** Research folders get their own structure, and cleanup learns what a folder is for before it suggests deleting anything.

It suits you if you direct agents and care about the result, but don't want to read every line they write. For quick scripts you probably don't need it. If you're an engineer who wants many agents working in parallel for hours, look at [pstack](https://github.com/cursor/plugins/tree/main/pstack), which goes much deeper there.

Want to try just one? `dfs-cleanup` is useful without the rest. Keep `dfs-standards` beside it.

## Install with your agent

Send this to a coding agent on your computer, such as Codex or Claude Code:

> Install DFDesign from https://github.com/DysonFabienSun/dfdesign and walk me through it.

Already downloaded the zip from the [latest release](https://github.com/DysonFabienSun/dfdesign/releases/latest)? Extract it, open the folder in your agent and say "Install DFDesign and walk me through it."

Your agent asks which agents you use, whether to add the skills everywhere or to one project, and where your projects live. Then it links the skills and shows you around.

**You need** a coding agent that reads `SKILL.md` skills, and git for code projects. The install script uses PowerShell 7. Without it, your agent copies the folders instead. I use DFDesign on Windows 11 and haven't tested it on macOS or Linux.

The skills are written in English. Your agent replies and writes in your language.

## The skills

| Skill | Ask for it like this |
|---|---|
| [dfs-project-setup](skills/dfs-project-setup/SKILL.md) | "Set up a new project: …" or "Set up this folder" |
| [dfs-plan](skills/dfs-plan/SKILL.md) | "Plan <a change>" |
| [dfs-execute-plan](skills/dfs-execute-plan/SKILL.md) | "Execute P1" |
| [dfs-review](skills/dfs-review/SKILL.md) | "P1 review" |
| [dfs-address-review](skills/dfs-address-review/SKILL.md) | "P1 fix R1" |
| [dfs-direct-task](skills/dfs-direct-task/SKILL.md) | Any small fix, without a plan |
| [dfs-interrogate](skills/dfs-interrogate/SKILL.md) | "Try to break this plan" |
| [dfs-verification](skills/dfs-verification/SKILL.md) | "Make this check repeatable" |
| [dfs-harness-audit](skills/dfs-harness-audit/SKILL.md) | "Audit this project" |
| [dfs-cleanup](skills/dfs-cleanup/SKILL.md) | "What can be deleted in this folder?" |
| [dfs-push-version-tag](skills/dfs-push-version-tag/SKILL.md) | "Push a version tag" |
| [dfs-agent-installer](skills/dfs-agent-installer/SKILL.md) | "Make this app installable by an agent" |
| [dfs-localize-cn-en](skills/dfs-localize-cn-en/SKILL.md) | "Translate this app into Chinese", or into English |
| [dfs-standards](skills/dfs-standards/SKILL.md) | "Show my DFDesign settings" |

## What to reply in chat

Plans, findings and questions get short IDs, so `P1 fix R1-A, waive R1-B` is a complete message.

| Reply | What happens |
|---|---|
| `ok` | Takes the recommended answers and carries on |
| `ok, Q2b` | The same, but with option b for question 2 |
| `Q1a Q2c` | Answers only those questions |
| `go` | Starts work that's already settled |
| `P1 review` | Checks the result of plan 1 |
| `fix R1-A` | Fixes that finding |
| `waive R1-B` | Leaves that finding as it is |
| `later R1-C` | Saves it as an idea for another time |
| `drop P1` | Abandons the plan and keeps a note of why |
| `accept` | Accepts a passed review and merges the plan |

DFDesign's own install uses the wizard that `dfs-agent-installer` teaches.

## Read more

- [Manual](docs/manual.md): what to say, step by step
- [Plan, build, review](docs/plan-build-review.md): why building and checking are kept apart
- [What belongs in AGENTS.md](docs/instruction-files.md): what the research says
- [Research and code need different folders](docs/workspaces.md)
- [References](docs/references.md)

## Make it yours

Your choices live in one file, `skills/dfs-standards/settings.local.md`, and your agent can change them for you. Everything else is Markdown you can edit. `ADAPT.md` in the zip, or [release/ADAPT.md](https://github.com/DysonFabienSun/dfdesign/blob/main/release/ADAPT.md) here, covers updating, removing and changing the skills.

## Works well together

DFDesign works on its own. [DFDesigner](https://github.com/DysonFabienSun/dfdesigner) is a Windows viewer for the designs your agent makes. With both, your agent shows a plan's visual questions as a board, you click the options you like and reply `picks`, and your choices go into the plan.

## For agents

When the user asks you to install DFDesign (if you're already in the extracted folder, go to step 3):

1. Ask where to keep it. Suggest a permanent folder, not Downloads or a temporary one.
2. Download the zip attached to the [latest release](https://github.com/DysonFabienSun/dfdesign/releases/latest) and extract it there. A clone also works.
3. Read `ADAPT.md` in the extracted folder (`release/ADAPT.md` in a clone) and run its setup wizard with the user, in their language.

## Licence and credits

[MIT](LICENSE). The checks for downstream effects, `dfs-interrogate` and `dfs-verification` adapt ideas from Lauren Tan's [pstack](https://github.com/cursor/plugins/tree/main/pstack) and Michael Denyer's [port for other agents](https://github.com/michael-denyer/pstack-claude).

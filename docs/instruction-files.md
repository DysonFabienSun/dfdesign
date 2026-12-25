# What belongs in AGENTS.md

The rules agents follow are in [agents-md.md](../skills/dfs-standards/agents-md.md). Sources are in [references.md](references.md).

## What the research found

- **Overviews don't help.** In a large 2026 study, repository overviews made no difference to results. Files written by a model slightly lowered success, and context files raised cost by over 20%. Files written by people helped a little, mostly by stating practices unusual for that repository.
- **Good files make agents faster, not smarter.** One study measured about 29% less run time and 17% fewer output tokens on focused tasks. Another found no effect on correctness. The failures were in design, choice of pattern and wiring, which no instruction file supplies.
- **Agents do what the file says.** Naming a tool makes them use it more. Every line is an instruction with a cost.
- **Rules learned from failures help.** Guidance refined over a few rounds of watching an agent stumble works. Guidance written in one go doesn't.

So `AGENTS.md` is **a list of rules and commands, not a briefing**. The plan and the review are what improve the work itself.

## Put in

1. **Exact commands.** The shell, how to run it, how to test one case.
2. **Rules a capable newcomer would break.** For example, "keep network and clipboard work off the input loop" or "save settings atomically and keep unknown keys". Each line prevents a real kind of bug.
3. **How work is done here.** Plans, scratch files, git and checks. The templates cover these.
4. **Pointers** to the spec, the layout guide and any project skills.

## Leave out

- **Status and history.** In one of my projects they took up 372 of 451 lines. Status goes in the plan index, and history goes in git.
- **Tours of the repository.** Agents list folders themselves.
- **General advice.** "Write clean code" changes nothing.
- **Long procedures.** Past about 15 lines, make a project skill and point to it.
- **Copies of the spec.** Link to it.

## Let it grow slowly

Add a rule when an agent actually made the mistake, or when you made a decision that has to hold. Remove it in the same commit that makes it untrue. Aim for under 80 lines.

Write rules in your own words. Agents should keep your wording and fix only what's ambiguous, because a rule you wrote is a decision and a paraphrase can lose it.

In a public repository, `AGENTS.md` and `plans/` are ignored by default. They're written for your own agents and often mention private folders.

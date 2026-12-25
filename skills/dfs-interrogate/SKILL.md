---
name: dfs-interrogate
description: Challenge a plan, interface or diff on explicit request for adversarial review or a second opinion. Ordinary plan reviews use dfs-review.
---

# Challenge a claim

Read `../dfs-standards/SKILL.md` first. It holds the shared rules and the user's settings.

1. Fix the target revision or plan version and the promised behavior. Read the actual callers, constraints and relevant tests before reading the author's conclusions.
2. Pick the most consequential assumption. Try a concrete counterexample such as an old saved file, a second consumer or a repeated action after failure. Use a safe existing check or disposable fixture within the permitted scope. Keep the target unchanged.
3. For an explicitly requested independent opinion, follow the reviewer rules below. Give the reviewer the revision, contract, permitted checks and read-only scope. Withhold your suspected answer. Ask for the input, expected and actual outcomes, command and location. Check returned evidence yourself.
4. Report reproduced failures first. Label inferred risks and untested paths separately. For a proposal distinguish current behavior from a prediction about proposed code. Zero confirmed failures is a valid result. Only dfs-review assigns review IDs and a verdict.

Default to local inspection. Respect host permissions. When the user asks for an independent opinion and the host can start a separate read-only agent, use one, with the model they asked for. If unavailable, give the local findings and disclose the missing independent check. Never claim model diversity without verifying it.

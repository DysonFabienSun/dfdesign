---
name: dfs-verification
description: Create or maintain a project-local verification skill when asked to make a repeated app check reusable. For a one-off check use the existing project procedure.
---

# Make an app check repeatable

Read `../dfs-standards/SKILL.md` first. It holds the shared rules and the user's settings.

1. Inspect AGENTS.md, existing run or verification skills and test commands. Reuse the project’s skill location and naming convention. If none exists, propose a project-local path and state how each intended host can load it. Keep global settings unchanged.
2. Pick one user-visible outcome. Identify a safe fixture, launch command, ready signal with timeout, action, expected state and an observable failure. Use the real app or its existing driver. Isolate writes from personal data.
3. Exercise the sequence before documenting it. Check that a deliberately wrong expectation fails and that a second clean run succeeds. Record any unavailable environment or untested step. Close only processes started for this check.
4. Within authorized scope, update the existing skill or write a SKILL.md with name, description, prerequisites, exact steps, evidence path and reset procedure. Reuse existing commands. Add a helper only for a missing operation. Keep evidence in project scratch.
5. On maintenance, reproduce the stale instruction, identify whether the app or the check regressed, and preserve the intended assertion. Report the changed path and results. Leave visual decisions to the user.

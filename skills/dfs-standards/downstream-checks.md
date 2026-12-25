# Checking downstream effects

Use this when a change affects a shared contract, stored data or a second consumer. Keep the evidence in existing plan sections.

1. **Plan.** Trace one affected caller outside the edited path. State the assumption that protects it in Context. Put a falsifiable check and expected result in Acceptance checks. For a local change with no credible second consumer, skip this step.
2. **Execute.** For a reproducible bug with a cheap local test, run it before fixing the bug. Confirm it fails for the intended reason. Run it again after the fix and record both outcomes in the same step. If the test already passes, revisit the reproduction. Keep tests within approved scope.
3. **Review.** Look for a missed consumer in the actual diff. Check the assumption against the strongest available evidence. Apply the reuse rules in [plans.md](plans.md). State what remains unverified if only static evidence is available.

For example, when you change how a setting is stored, save a non-default value in the old format first. Open it with the new code and check that the value survives. Then try a file with no value as a control, because a failed read can silently look like the default.

## Optional skills

- Use dfs-interrogate for a requested challenge. Keep findings advisory until the reviewer verifies them.
- Use dfs-verification when asked to capture a repeated check in a project-local skill.

These techniques, and the two skills above, adapt ideas from Lauren Tan's [pstack](https://github.com/cursor/plugins/tree/main/pstack) (MIT) and Michael Denyer's [port for other agents](https://github.com/michael-denyer/pstack-claude).

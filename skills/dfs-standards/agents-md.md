# AGENTS.md standard

Templates: `templates/AGENTS.code.md`, `templates/AGENTS.workspace.md`.

## Holds
1. Environment and exact commands (shell, package manager, run/test/lint, build output locations).
2. Invariants a capable newcomer would violate, written as rules. Add a short reason when it isn't obvious.
3. Workflow contracts: plans, verification, scratch, git, releases (from the templates).
4. Pointers: SPEC/specs, style or layout guides, repo-local skills.

## Never holds
- Status, current task, delivery or session logs, history.
- Directory tours or architecture overviews beyond two sentences.
- Generic advice ("write clean code", "be careful").
- Procedures longer than ~15 lines. Put them in a repo-local skill at `.agents/skills/<name>/SKILL.md` and add one pointer line.
- Text duplicated from SPEC. Link it instead.

## Size and growth
- Aim for under 80 lines; ~150 is the ceiling. Above that, move procedures out or delete stale rules.
- Add a rule only when (a) an agent actually made the mistake, or (b) the owner made a decision that must hold.
- Delete or fix a rule in the same commit that makes it untrue.
- Name the tool or command you want used. Agents use what is named, so don't name tools you don't want used.

## Cross-agent
- Rules live in `AGENTS.md`, which most coding agents read. For Claude Code, add a `CLAUDE.md` holding only `@AGENTS.md`, unless the settings say it isn't needed. Never keep rules in both.
- A rule in one agent's global instructions doesn't reach another agent. If every agent must follow it, give it one line here.
- Track AGENTS.md in git in private repos. If it must contain personal paths, move them to a git-ignored `AGENTS.local.md` and point to it. Public repos ignore AGENTS.md (`git.md` → Public repos).

## Owner-written text
- Keep the owner's wording. Change only what is ambiguous or contradictory, and show the diff.
- When restructuring an existing AGENTS.md, move status and history verbatim to their proper home (plans index, `ledger/`, `docs/history.md`). Don't summarize them away.

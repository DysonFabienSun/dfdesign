# References

Sources behind these pages, each with what I took from it. Links checked 2026-12-25.

## Instruction and context files

- Gloaguen, Mündler, Müller, Raychev, Vechev. **Evaluating AGENTS.md: Are Repository-Level Context Files Helpful for Coding Agents?** arXiv:2602.11988 (Feb 2026, v3 Sep 2026). <https://arxiv.org/abs/2602.11988>
  Overviews don't help; LLM-generated files slightly hurt; +20% cost; files help by stating practices unusual for the repo; named tools get used more.
- Lulla et al. **On the impact of AGENTS.md files on the efficiency of AI coding agents.** arXiv:2601.20404 (Jan 2026). <https://arxiv.org/abs/2601.20404>
  Curated files: −28.6% runtime, −16.6% output tokens on focused PRs.
- **Do Context Files Help Coding Agents? A Two-Agent Ablation Study on Real Repositories.** arXiv:2607.27250 (Jul 2026). <https://arxiv.org/pdf/2607.27250>
  Two widely used coding agents: context strategy doesn't move correctness; failures are design, pattern choice and wiring.
- **Probe-and-Refine Tuning of Repository Guidance for Coding Agents.** arXiv:2606.20512 (Jun 2026). <https://arxiv.org/pdf/2606.20512>
  Guidance refined over rounds of observed failures helps; one-shot guidance doesn't.

## Multi-agent coordination

- **CooperBench: Why Coding Agents Cannot be Your Teammates Yet.** arXiv:2601.13295 (Jan 2026). <https://arxiv.org/abs/2601.13295>
  Collaborating agents ~30% lower success than one agent doing both tasks.
- **Verifying Coordination in Parallel Coding Agents: NP-Bench and a Scheduling Planner.** arXiv:2610.07261 (Oct 2026). <https://arxiv.org/html/2610.07261>
  Each agent passes its own checks; integration still breaks. A scheduling planner fixes merge conflicts.
- **Understanding and Bridging the Planner-Coder Gap.** arXiv:2510.10460 (v2 Jan 2026). <https://arxiv.org/html/2510.10460v2>
  The handoff between planner and coder is the main weak point.
- **SEMAG: Self-Evolutionary Multi-Agent Code Generation.** arXiv:2603.15707. <https://arxiv.org/html/2603.15707>
  A separate plan-verification role adds measurable gains over planner+coder alone.

## Harness engineering (industry)

- Anthropic. **Effective harnesses for long-running agents** (Nov 2025). <https://anthropic.com/engineering/effective-harnesses-for-long-running-agents>
  Initializer sets up the environment, a progress file and a feature list; each later session reads state, does one feature, verifies it end to end, commits.
- InfoQ. **Anthropic's three-agent harness** (Apr 2026). <https://infoq.com/news/2026/04/anthropic-three-agent-harness-ai/>
  Planner / generator / evaluator; a separate evaluator with a rubric and live-UI inspection is the strongest lever; context resets with structured handoff artifacts beat compaction.
- Anthropic. **Effective context engineering for AI agents** (Sep 2025). <https://anthropic.com/engineering/effective-context-engineering-for-ai-agents>
  Context is a finite budget; load what's needed just in time.

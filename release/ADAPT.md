# Start here · DFDesign 1.0.0

Extract the whole folder to a permanent location, open it in your coding agent and say:

> Install DFDesign and walk me through it.

DFDesign is a set of skills that give coding agents a steady way to work: set up a project, plan a change, build it, review it, and ask you at the points that matter. Everything is plain Markdown under the MIT licence, and you can edit all of it.

## Agent setup wizard

Run this when the user asks to install or set up DFDesign. They don't need to know this file exists, so ask in plain words and in their language. Run it once and reuse answers already given.

First look, without changing anything:

- **Is this folder somewhere permanent?** Downloads, a temporary folder or a test folder isn't. Offer to copy it to a folder the user chooses, and work from there. If you can't tell, ask.
- **Do any `dfs-` skills already exist,** in the user's own skill folders or in the project's? Look at the folders in the table below, and at where any links point.
  - Links into a folder that has `skills/dfs-standards` and `scripts/install-skills.ps1` are an earlier copy of this release. Follow "Update".
  - Anything else is a different set. Follow "If the names clash".

Start your message with a one-sentence welcome, then anything you found that affects the answers, then these questions together. The recommended choice is first in each:

1. **Which coding agent do you use?** Just this one, planning and building in separate sessions. Or more than one: ask which plans and reviews, and which builds.
2. **Try it in one project first, or use it everywhere?** One project. Ask for its folder if needed.
3. **Where do new projects go, and do you have a folder for research or notes?** Ask me each time.
4. **Any rules every project should follow?** None for now. Otherwise, for example, a shell, a package manager or a commit style.

Don't ask about AI attribution or Orca. Say in the summary that commits carry no AI attribution unless they change that setting. Set `Handoff: orca` only if the user says they use Orca to run agents.

### If the names clash
A project's skills don't always win. In Claude Code, a skill in the user's own folder is used instead of one with the same name in a project, so a trial in one project would run a mix of both sets. For another agent, check its documentation. Name the skills that clash and where they come from, explain this in a sentence, and add a question that offers:

- **Keep the old ones and don't install DFDesign for that agent.** Give the tour below instead, so the user can decide later. This is the safe default.
- **Take the old links away for now.** Only links, never the files they point to, and only after showing the exact list. Say that this affects every project that uses that folder. Save the names and targets in `removed-links.txt` in this folder so they can be put back. Skills with other names stay.
- **Install anyway and accept the mix.** Say which skills will still be the old ones.

Never delete or change a skill folder that isn't a link. The user has to move it.

### Write the settings
Copy `skills/dfs-standards/settings.example.md` to `skills/dfs-standards/settings.local.md`, replace its opening paragraph with "The user's DFDesign settings.", and fill it in from the answers. Keep the user's own rules in their words. Only these skills read that file, so offer to add a rule every agent must follow to the project's `AGENTS.md` too.

### Link the skills
| Agent | One project | Every project |
|---|---|---|
| Codex | `<project>/.agents/skills` | `$HOME/.agents/skills` |
| Claude Code | `<project>/.claude/skills` | `$HOME/.claude/skills` |

For another agent, use the folder its documentation names. Show the user the target folders, then run this in PowerShell 7 from the DFDesign folder:

```powershell
pwsh -File scripts/install-skills.ps1 -Target "<skills folder>"
```

It links each skill, so this folder has to stay where it is. Run it once per folder. It never replaces something that's already there: it lists what it skipped and exits with 1. If links don't work for the agent, or PowerShell 7 isn't available, copy every folder in `skills/` into the target, side by side. Links inside a project are for this machine, so keep them out of its commits: in a git project, add the linked folders to `.git/info/exclude`, which changes no tracked file. Then check that `git status` doesn't list them.

### Check it
1. Each target holds all fourteen `dfs-` folders, and `dfs-standards/settings.local.md` can be read through the target.
2. No other skill folder the agent reads has a skill with the same name. If one does, say which copy will be used.
3. Tell the user to start a new session, or reload the skills if the agent can, and ask for "my DFDesign settings". The answer should match what they chose.

### Finish with a short tour
Report what was created and where. Then explain, in a few lines, with one of their real projects as the example if they named one:

- "Set up a new project" or "Set up this folder" starts the setup wizard.
- "Plan <a change>" writes a plan and asks questions. Reply `ok` to take the recommended answers.
- "Execute P1" builds it, "P1 review" checks it, and `accept` finishes it.
- Small fixes need no plan. Just ask.

Offer to start with one of these, and point to `docs/manual.md`. On Windows, mention [DFDesigner](https://github.com/DysonFabienSun/dfdesigner) once: a separate viewer where the user clicks the design they like, and the choice goes into the plan. DFDesign works without it. Don't install it unless they ask. Setup ends here.

## Update
Keep the old folder until the new one works. Copy its `skills/dfs-standards/settings.local.md` into the new folder. Ask whether the user edited any skills, and carry those edits over. Run `scripts/install-skills.ps1 -Target <skills folder> -Remove` from the old folder, then the install from the new one. Leave the old folder for the user to delete.

## Remove
Run `scripts/install-skills.ps1 -Target <skills folder> -Remove`. It takes away only the links to this folder. Projects keep their `AGENTS.md` and plans, which are ordinary files.

## Make it yours
- Start with `settings.local.md`. "My rules" applies to every project and wins over the standards.
- To change a rule for good, edit the standard in `skills/dfs-standards/`, then any skill that repeats it. Search for the old wording in both.
- Keep the plan statuses, IDs and template headings in step across skills. `dfs-plan`, `dfs-execute-plan`, `dfs-review` and `dfs-address-review` read each other's files.
- Add a rule after an agent makes the mistake, not before.
- Your own skills can sit beside these. Give them another prefix so updates don't collide.

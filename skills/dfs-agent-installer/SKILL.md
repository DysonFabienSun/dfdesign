---
name: dfs-agent-installer
description: Make a project installable by the recipient's own coding agent - one plain sentence starts a setup wizard that asks a few questions, checks the computer, sets things up and shows the user around. Works for a public repository, a release zip or a folder sent to a friend. Use when the user wants to share, release, package or hand over an app, tool or set of skills so that others can install it with an agent, or asks for an agentic installer.
---

# Agent installer

Read `../dfs-standards/SKILL.md` first. It holds the shared rules and the user's settings.

The recipient sends one sentence to their agent, such as "Install <App> from <link> and walk me through it." Everything after that is written for the agent, and the person only answers questions. Below, **owner** is the person sharing the project and **recipient** is the person installing it.

## 1. Choose how it's delivered
Ask the owner who it's for, then recommend one:

| Delivery | Fits |
|---|---|
| Public repository only | Text, skills, or code that runs from source. Nothing to build or bundle |
| Release zip, linked from the repository | Apps with a built or bundled part, or recipients who don't use git |
| A zip or folder sent privately | A one-off for someone the owner knows. Say in its README that it gets no updates or support |
| The platform's own installer or package manager | A finished app for people without an agent. The wizard can still do its setup and tour |

Use one repository per project. A separate public copy is worth it only when much of the original is private.

## 2. Find what only works for the owner
Search the tracked files for:
- absolute paths, user names, email addresses, account names and private links
- the owner's folder layout, naming habits and app names built into the logic
- other tools of the owner's that it needs, and what breaks without each one. Check the code, because a failure may be caught and only logged

Then, for each one:
- **A choice** goes into a git-ignored local settings file, with a tracked example beside it and defaults that suit a stranger's computer.
- **A missing tool** is bundled if its licence allows, replaced by a public one, or made optional.
- **A secret or personal file** comes out first, and out of the history before that history is published. A leaked key also has to be replaced.

For a private one-off, a table of places to edit can stand in for a settings file.

## 3. Write the wizard
Copy `reference/ADAPT.template.md` to `release/ADAPT.md` and fill it in. What makes a good one:

- **The recipient never needs to know the file exists.** No "read ADAPT.md" in the sentence they send.
- **Look before asking.** Find an existing installation first, and offer to update it or keep both. Look for anything else with the same name too, in every place the system searches. The new copy can be installed perfectly and still never be used.
- **Ask everything together, once.** About five questions at most, in plain words and in the recipient's language, with a recommended choice for every one. Leave out anything with a safe default, and mention it in the summary.
- **Ask before touching anything outside the folder:** global commands, shortcuts, skills for every project, startup entries. Default to no.
- **Give exact commands and the result to expect.** Say what to do when one fails. Never overwrite something that's already there, and say what to offer instead of only what not to do.
- **Prove it works** by using it for real, not just by checking that files exist.
- **Finish by showing it.** End with a guide, a sample or a first task, not a list of files.
- **Say how to update and remove it,** and what stays behind. For something that runs from source, the update keeps the recipient's own changes: adapt `reference/update-with-changes.md`.

## 4. Make it start by itself
- **README:** near the top, a "send this to your agent" sentence with the link, then what the recipient needs and what the agent will ask. Near the end, a "For agents" section: where to put it, what to download, and which file to follow.
- **`AGENTS.md` in what's delivered:** a few lines saying that "install" or "set up" means running the wizard now, in the user's language. Start from `reference/AGENT-START.template.md`. Add a `CLAUDE.md` holding only `@AGENTS.md`. Keep these separate from the project's own `AGENTS.md`, which holds rules for working on it.
- If the project has an agent skill, the wizard links it and asks where: one project or all of them.
- Add a licence the owner chooses. Without one, nobody has permission to change the code.

## 5. Check what will be shared
For a zip, copy `reference/release.example.json` to `release/release.json`, list what ships, commit, then run:

```powershell
pwsh -File "<this skill>/scripts/export-zip.ps1" -Project "<project>"
```

It copies only tracked files, adds the wizard and start files, scans for the owner's name, email, user name, home folder and any patterns listed, and writes a zip only if the scan is clean. For another kind of delivery, use `-NoZip` to run only the scan. It checks text files under 4 MB, so look at images and other files yourself.

Before a repository becomes public, also scan its whole history and the names and emails on its commits. Show the owner what you found and let them decide.

## 6. Test it as a stranger
1. Extract or clone what will be shared into a new folder with a space in its name. Give it its own settings, data and ports, so it can't touch the owner's copy.
2. Follow the wizard exactly as written. Fix the wizard, not the test, when a step needs knowledge that isn't in it.
3. Run the project's tests there. Then test updating, removing and installing over something that already exists.
4. **Recommend a test with a fresh agent,** every time, before the owner sends or publishes anything. Ask it as a question with "yes" recommended, and start the agent only after the owner agrees. This finds the most.
   - Use a new agent or session, not one that helped build the release. Give it only the folder and the one sentence, and nothing about the project.
   - Have it send you every question it would ask the user, and answer as the recipient. Answer only what it asks. If it can't reach you, the owner can answer it directly.
   - Set limits that protect this computer: the owner's installed copy, live settings, keys, paid requests, and where it may write. A limit can also hide a question the wizard should ask, so say which ones it did.
   - Ask for a report on what it ran, where the wizard was wrong or made it guess, and what it did without asking.
   - Check that the owner's copy is unchanged, fix what's real, export again and retest. Tell the owner if no agent ran the revised wizard.
5. Say what you couldn't test, such as other operating systems or agents.

## 7. Share it
Creating a repository, making one public, pushing and publishing a release each need the owner's explicit yes. Afterwards, download it the way a recipient would and compare it with what you tested.

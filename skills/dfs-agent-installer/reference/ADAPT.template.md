# Start here · <App> <version>

Extract the whole folder to a permanent location, open it in your coding agent and say:

> Install <App> and walk me through it.

<Two sentences: what it does, and who it's for. Licence.>

## Agent setup wizard

Run this when the user asks to install or set up <App>. They don't need to know this file exists, so ask in plain words and in their language. Run it once and reuse answers already given.

First look, without changing anything: is this folder somewhere permanent, and is <App> already installed? <How to tell an earlier copy from something else with the same name.> If it's an earlier copy, follow "Update" before the questions. <What to offer if it's something else.>

Ask these together, with the recommended choice first:

1. **<Question in plain words>** <Choices, the default, and what each one changes.>
2. **<Question>**

### Check the computer
<What it needs, with a command to check each one and what to do if it's missing.>

### Set it up
<Exact commands, in order. After each, the result to expect. Settings go in `<local settings file>`.>

### Only if the user chose it
<Shortcut, global command, agent skill. For each: check for a conflict, the command, how to confirm it worked.>

### Finish by showing it
Report what was created and where, what was skipped and anything still to check. Then <open the guide, or run a first real task>.

## Update
<What to carry over, how to switch, and what to leave for the user to delete. Say how to keep both, if that's possible. If the app runs from source, use the steps in `update-with-changes.md` so the user's own changes survive.>

## Remove
<What to remove, and what stays: usually the user's data.>

## Make it yours
<A short table of files and what can be changed in each, then the rules a change must respect.>

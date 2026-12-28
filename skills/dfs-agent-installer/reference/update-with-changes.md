# Update and keep the user's changes

Steps for an app that runs from source. Copy them into the Update section of `release/ADAPT.md`, and fill in `<App>`, the checks and what to carry over. Everything below is written for the recipient's agent.

---

### 1. Look for changes
Find the installed version (`<how>`) and the newest release. Change nothing yet.

- **Clone:** `git fetch --tags origin`, then `git status --short` and `git log --oneline v<installed>..HEAD`. If `v<installed>` isn't an ancestor of `HEAD`, use `git merge-base HEAD v<new>` instead.
- **Zip:** download the release zip of the *installed* version and compare it with the user's folder: `git diff --no-index --stat "<release folder>" "<user's folder>"`. Ignore `node_modules` and the settings files listed under "carry over".

Nothing changed: update as usual. A clone uses `git merge --ff-only v<new>`. Otherwise tell the user in one or two sentences what they changed, and that you'll try to keep it.

### 2. Save them and combine beside the working copy
The user's copy keeps running until step 4. Every `git commit` and `git merge` below gets `-c user.name=local -c user.email=local@localhost` after `git` if no Git identity is set.

**Clone:**
```powershell
git switch -c my-changes          # skip if already on it
git add -A                        # look at the list first: no secrets, no large files
git commit -m "My changes"        # skip if everything was committed
git worktree add -b update-<new> "../<App> update" my-changes
git -C "../<App> update" merge v<new> -m "Update to <new>"
```

**Zip:** make a temporary repository with `git init` and `git config core.autocrlf input`. Commit the installed release, and create the branch `new` there. On a second branch `mine`, replace the files with the user's folder and commit. On `new`, replace them with the new release and commit. Then merge `new` into `mine`. Leave out `node_modules` and the "carry over" files, and copy those afterwards.

### 3. Resolve and check
For each conflict, read both sides and find out what the user wanted. Start from the new version's code and put the user's change back in. If the new version already does what they wanted, drop their change and say so. Look at changed files without conflicts too: a merge can be clean and still break something.

Run `<the app's checks>` in the combined folder.

### 4. Switch over
Show the user what stays, what the new version replaced and what you had to rewrite. After a yes, close `<App>`.

- **Clone:** `git merge --ff-only update-<new>` in the user's folder, `<install dependencies>`, then `git worktree remove "../<App> update"` and `git branch -d update-<new>`. If the app fails afterwards, `git reset --keep ORIG_HEAD` brings the old version back. The next update starts at step 1 again, so stay on `my-changes`.
- **Zip:** put the combined files in a new permanent folder, carry over `<settings files>`, and point the skills and shortcuts there. Leave the old folder for the user to delete.

### If it doesn't work out
Stop when the new version has rebuilt the part the user changed, so their change would have to be written again, or when the checks still fail after one focused fix. Don't keep patching. Remove the combined folder (clone: `git worktree remove --force` and `git branch -D update-<new>`). The user's copy hasn't changed. Say in plain words what clashes, then ask:

- **Use the GitHub version (recommended, less work).** Their changes stay on the branch `my-changes` or in the old folder. For a clone: `git switch -c main-<new> v<new>`.
- **Keep my version and stop updates.** Nothing changes. Say that they also won't get fixes. They can ask for an update again at any time.

Rewriting the change for the new version is a third choice if the user asks for it. Plan it as its own task.

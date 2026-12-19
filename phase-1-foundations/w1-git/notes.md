# Git: a practical reference

> Week: W1 · Date: 2026-12-17 · Sources: Pro Git ch. 2, 3, 7.6–7.7, 10; man git-reset, git-reflog, git-rebase, git-push

## 1. Mental model

Git is a content-addressable key-value store. Everything else is a pointer.

| Thing | What it really is |
| --- | --- |
| blob | file content (no name) |
| tree | a directory: names → blobs/trees |
| commit | tree + parent(s) + author + message |
| branch | a file holding one commit hash: `.git/refs/heads/main` |
| HEAD | a file saying which branch I'm on |

```
$ cat .git/HEAD
ref: refs/heads/main
$ cat .git/refs/heads/main
8f5406e...
```

A commit never changes. "Changing history" means creating new commits and moving a pointer.

## 2. Daily flow

```
git switch main && git pull           # start from fresh main
git switch -c <topic>/<short-name>    # one branch per change
# edit
git status
git diff                              # working tree vs staging
git add -p                            # stage what belongs together
git diff --staged                     # staging vs last commit
git commit -m "Add X"                 # imperative mood
git push -u origin <branch>           # open PR, CI runs, merge
git switch main && git pull
git fetch --prune                     # drop deleted remote branches
git branch -d <branch>                # delete merged local branch
```

## 3. Merge vs rebase

- **Fast-forward:** target has no new commits, the pointer just moves. No new commit.
- **Merge commit:** both sides moved. New commit with 2 parents. History is true but branchy.
- **Rebase:** replay my commits on top of the target. New hashes, linear history.

| Option | Pros | Cons | When |
| --- | --- | --- | --- |
| Merge | Never rewrites history, safe on shared branches, shows when a feature landed | Noisy graph, harder `bisect`/`log` | Integrating into shared branches (main, prep, uat) |
| Rebase | Linear, clean history, easy review | Rewrites hashes; dangerous on shared branches; conflicts per commit | Updating my own local/feature branch before PR |
| Squash merge | One commit per PR on main | Loses commit detail | Small PRs, messy branch history |

**Golden rule:** never rebase commits that others already pulled.

### My decision
Merge and rebase both solve the problem of combining diverged branches. With merge, commit hashes stay the same and a new merge commit with two parents is created; this can make the history noisy. With rebase, my commits are replayed on top of the target branch with new hashes, so the history is linear and clean. But rebasing a shared branch rewrites history that others have already pulled. So I use rebase on my personal branches for clarity, and merge on shared branches for safety.

## 4. Recovery card

| Problem | Fix |
| --- | --- |
| Undo unstaged edits in a file | `git restore <file>` |
| Unstage a file | `git restore --staged <file>` |
| Fix last commit (message/forgotten file), not pushed | `git add ...` then `git commit --amend` |
| Drop last commit, not pushed | `git reset --hard HEAD~1` |
| Make local branch equal to remote | `git fetch` then `git reset --hard origin/main` |
| Undo the last merge/pull/rebase | `git reset --hard ORIG_HEAD` |
| "I lost a commit" | `git reflog` → find hash → `git reset --hard <hash>` or `git branch rescue <hash>` |
| Undo a commit already pushed to a shared branch | `git revert <hash>` (new commit, no rewrite) |
| Delete merged branch | `git branch -d` (safe, refuses if unmerged) |
| Delete unmerged branch | `git branch -D` (force; reflog still has it) |

**reset modes:** `--soft` moves the branch only, `--mixed` (default) also resets staging, `--hard` also overwrites the working tree.

**When is data truly lost?**
- Uncommitted changes overwritten by `reset --hard`, `restore`, `checkout -- .`. Git never saw them. → `git stash` first.
- Commits that are unreachable *and* older than the reflog expiry (default 90 days reachable / 30 days unreachable) after `git gc`.
- The reflog is local. A fresh clone has no reflog.

## 5. Remote

- `origin` = name of the remote. `origin/main` = my local copy of where main was on the server at my last `fetch`. It does not update by itself.
- `git fetch` = download, change nothing in my branches.
- `git pull` = `fetch` + `merge`. `git pull --rebase` = `fetch` + `rebase`.
- **Rejected push** (`non-fast-forward`): the remote has commits I don't have. Fix: `git pull` (or `pull --rebase`), then push. Never "fix" with `--force`.
- `git push --force-with-lease`: force push *only if* the remote is still where I last saw it. Use only on my own branches (e.g. after rebasing my PR branch). Caveat: a background `fetch` (IDE) updates `origin/*` and silently defeats the lease.

## 6. Repo hygiene

**Line endings (Windows):** `.gitattributes` in the repo, not per-machine `core.autocrlf`:
```
* text=auto eol=lf
*.cmd text eol=crlf
```
`core.fileMode false` on Windows to ignore `100755 → 100644` noise. IntelliJ line separator: LF.

**Branch protection (`leetcode-java`, ruleset `protect-main`):**

| Rule | Setting | Why |
| --- | --- | --- |
| Require PR | on | Every change goes through review + CI, including `PROGRESS.md` |
| Required approvals | 0 | Solo repo, I can't approve my own PR |
| Required status check | `test` (job name in `ci.yml`) | Main is always green |
| Block deletion / force push | on | Main history can't be rewritten |
| Require linear history | off | I use merge commits |

## 7. Work scenario: wrong pull into a feature branch

**Setup:** `feature/x` was branched from `prep`. Work done, should go to `prep`. By mistake I ran `git pull origin uat`. Now the branch has many uat-only commits and can't go to prep.

**Fix (nothing pushed yet):**
```
git status                      # clean? if not: git stash
git reset --hard ORIG_HEAD      # right after the pull
# or, if I did other things since:
git reflog                      # find "commit: <my message>" before "pull"
git reset --hard <hash>         # e.g. HEAD@{1}
git log --oneline prep..HEAD    # check: only my commits left
```
`git log` alone also works to find my last commit, but if the pull was a merge, uat commits are mixed in; `git log --first-parent` or `reflog` is clearer.

**If I already pushed the bad branch:** reset as above, then `git push --force-with-lease` (my own branch only).

**Alternative:** `git switch -c feature/x-clean origin/prep` and `git cherry-pick <my commits>`.

## 8. Interview one-liners

- "A branch is just a movable pointer to a commit; HEAD tells Git which pointer I'm on."
- "I rebase my own branch to keep it current, and merge into shared branches. I never rebase public history."
- "Reset rewrites history and is for local work; revert adds an inverse commit and is safe for shared branches."
- "Reflog is my local undo history: almost nothing committed is lost for about 90 days."
- "Fetch is safe and read-only; pull is fetch plus merge, so it changes my branch."
- "I use force-with-lease, never plain force, and only on branches I own."

## Open questions
- [ ]

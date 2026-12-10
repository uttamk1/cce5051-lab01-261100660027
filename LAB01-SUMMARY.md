# Lab 01 · Git in practice: summary

<!--
How to fill this in
- Replace every . `./scripts/check.sh summary` lists the ones you missed.
- Paste REAL output from your terminal inside the ```text blocks. Trim long output, but don't edit it.
- "In your own words" answers: 2 to 4 sentences that explain why, not only what.
- Commit this file as you go, with a message such as: docs(summary): add step 2
-->

- **Name:** Uttam K
- **ID:** 261100660027
- **Repository:** https://github.com/uttamk1/cce5051-lab01-261100660027  <!-- https://github.com/<your-username>/cce5051-lab01-<your-id> -->
- **Git version:** 2.34.1  <!-- output of: git --version -->

---

## Step 1 · Commits that tell a story

**`git log --oneline` after step 1:**

```text
134cc87 (HEAD -> main, origin/main, origin/HEAD) chore: ignore env files
3769428 feat(events): add the open source sprint the cloud club asked for the sprint to be listed
bdf03f1 fix(events): correct the hackathon title
dd746f1 Initial commit
```

**`git diff` and `git diff --staged` both showed something different. In your own words, what does each one compare?**
`git diff` compares the files in my working folder with the staging area, so it shows changes I have made but not yet `git add`ed. `git diff --staged` compares the staging area with the last commit, so it shows exactly what will go into the next commit. That is why after `git add events.py`, plain `git diff` showed nothing but `git diff --staged` showed the kick-of to kick-off fix.

## Step 2 · A commit hook the whole team shares

**What the hook did with each message** (write *accepted* or *refused*, and the reason it printed):

| Message | Result |
|---|---|
| `added new event` | refused: `commit-msg: "added new event" does not follow our commit rules.` (no type like feat/fix at the start) |
| `Feat: add an event` | refused: `commit-msg: "Feat: add an event" does not follow our commit rules.` (the type must be lower-case) |
| `feat(events): add a long list of every single event that the cloud club is planning for this term` | refused: `commit-msg: the first line has 97 characters. Keep it to 72 or fewer.` |
| `fix(events): sort events by day` | accepted: the hook printed nothing and exited with 0 |

**`git ls-files -s .githooks`:**

```text
100755 1ac90116e2e9a6edc8ff8efb21077854262b9ddf 0	.githooks/commit-msg
100755 a579e755fe43c7d890ba6e888ed643473e7fe1bd 0	.githooks/pre-commit
```

**In your own words: why does a teammate who clones your repository not get your hooks automatically, and what one command do they need to run?**
Git never copies hooks or the `core.hooksPath` setting when you clone: hooks in `.git/hooks` are not part of the repository, and `core.hooksPath` is stored in the local `.git/config`, which is not pushed. Our hooks are committed in `.githooks`, so a teammate already has the files, but Git will not use them until they point Git at that folder with `git config core.hooksPath .githooks` (the README says this).

## Step 3 · A teammate pushes first

**The error `git push` printed when it was rejected:**

```text
To https://github.com/uttamk1/cce5051-lab01-261100660027.git
 ! [rejected]        main -> main (fetch first)
error: failed to push some refs to 'https://github.com/uttamk1/cce5051-lab01-261100660027.git'
hint: Updates were rejected because the remote contains work that you do
hint: not have locally. This is usually caused by another repository pushing
hint: to the same ref. You may want to first integrate the remote changes
hint: (e.g., 'git pull ...') before pushing again.
hint: See the 'Note about fast-forwards' in 'git push --help' for details.
```

**The conflict as Git left it in `events.py` (with the marker lines):**

```text
<<<<<<< HEAD
    ("Thu", "Placement talk"),
||||||| 72ea6dd
    ("Wed", "Placement talk"),
=======
    ("Wed", "Placement talk, 10 am, Room 101"),
>>>>>>> 0afe50220f06e1b3e2f03ece7a9550b3894a210c
```

**`git log --oneline --graph -5` after you pushed the merge:**

```text
*   ed57aab Merge branch 'main' of https://github.com/uttamk1/cce5051-lab01-261100660027
|\  
| * 0afe502 feat(events): add time and room for the placement talk
* | 9c8feb4 fix(events): move the placement talk to thursday
|/  
* 72ea6dd build: share git hooks with the team
* fca1605 docs(summary): add step 1
```

**In your own words: why was your push rejected, and why did `git pull` stop with a conflict instead of merging on its own?**
My push was rejected because the teammate had already pushed a commit to `main` that I did not have, and a normal push only adds commits on top of what GitHub has; it will not throw away their work (that is why we never use `--force`). `git pull` then fetched their commit and tried to merge it, but we had both changed the same line (I changed Wed to Thu, they added the time and room), so Git could not know which version was right and stopped for me to decide. I kept both changes: `("Thu", "Placement talk, 10 am, Room 101")`. (My `merge.conflictStyle` is `diff3`, so Git also showed the original line between `|||||||` and `=======`.)

## Step 4 · A pull request

**Link to your merged pull request:** https://github.com/uttamk1/cce5051-lab01-261100660027/pull/1

**Who reviewed it, and what did they ask for?** I worked alone, so the review was done from my own account (uttamk1). On the `def count(events):` line it asked: "Please add a docstring that says what count returns." I added the docstring in a second commit (`docs(events): explain what count returns`), replied "Done" and resolved the conversation, then merged with a merge commit and deleted the branch.

**`git log --oneline --graph -5` on main after `git pull`:**

```text
*   61080da Merge pull request #1 from uttamk1/feature/count
|\  
| * d0721ec docs(events): explain what count returns
| * 35e2ee5 feat(events): show how many events there are
* | b09fc69 docs(summary): add steps 2 and 3
|/  
*   ed57aab Merge branch 'main' of https://github.com/uttamk1/cce5051-lab01-261100660027
|\  
```

## Step 5 · A release, and which workflow you used

**`git show v1.0.0 --stat` (first 12 lines are enough):**

```text
tag v1.0.0
Tagger: uttamk1 <uttamk102002@gmail.com>
Date:   Thu Dec 10 16:34:03 2026 +0530

Release 1.0.0

commit 61080daaa61634a763e2a0f7ede9facc36c41107
Merge: b09fc69 d0721ec
Author: uttamk1 <109649940+uttamk1@users.noreply.github.com>
Date:   Thu Dec 10 16:33:00 2026 +0530

    Merge pull request #1 from uttamk1/feature/count
```

**Which workflow did this repository follow today: trunk-based development, GitHub flow or GitFlow? Give two facts from your history that show it.**
GitHub flow, which is a simple form of trunk-based development. First, `main` is the only long-lived branch: there is no `develop` or `release/*` branch, and the one feature branch (`feature/count`) lived for a few minutes and was merged through pull request #1 and then deleted. Second, the release was made by tagging `v1.0.0` straight on a commit of `main` (the PR merge commit `61080da`), not by cutting a release branch.

**A team ships a desktop app once every three months, and shops keep using old versions for a year. Which workflow would you choose for them, and why?**
GitFlow. With a release only every three months and shops running old versions for a year, the team needs long-lived release branches: each release (for example `release/1.2`) can get its own hotfix branches and patch tags like `v1.2.1`, while new work carries on in `develop` for the next version. Trunk-based development assumes everyone runs the latest `main`, which is not true for this app, so it would make fixing an old version much harder.

## Step 6 · Self-check

**Output of `./scripts/check.sh all`:**

```text
== Setup
  [PASS] this folder is a Git repository with a GitHub remote named origin
  [PASS] user.name and user.email are set
  [PASS] git pull is set to merge (pull.rebase false)
== Step 1 · Commits that tell a story
  [PASS] the typo is fixed: events.py says Hackathon kick-off
  [PASS] a fix commit and a feat commit exist
  [PASS] .gitignore lists .env
  [PASS] .env was never committed
== Step 2 · A commit hook the whole team shares
  [PASS] core.hooksPath is .githooks
  [PASS] .githooks/commit-msg is committed as executable (100755)
  [PASS] .githooks/pre-commit is committed as executable (100755)
  [PASS] .gitattributes forces LF line endings for the hooks
  [PASS] README.md tells teammates to run git config core.hooksPath .githooks
  [PASS] commit-msg refuses: added new event
  [PASS] commit-msg refuses a subject longer than 72 characters
  [PASS] commit-msg accepts: fix(events): sort events by day
  [PASS] commit-msg accepts Git's own merge messages
  [PASS] pre-commit refuses a staged .env file
== Step 3 · A teammate pushes first
  [PASS] main has a merge commit that joined two changes to events.py
  [PASS] events.py has no conflict markers left
  [PASS] the resolved line keeps both changes: Thu and Room 101
  [PASS] python3 events.py still runs
== Step 4 · A pull request
  [PASS] main has the merge commit from your pull request
  [PASS] a pull request had at least two commits (your change and the review fix)
  [PASS] events.py has a count function with a docstring
  [PASS] main is the only local branch left
  [PASS] no deleted GitHub branches are still listed (git fetch --prune)
== Step 5 · A release
  [PASS] the tag v1.0.0 exists and is annotated
  [PASS] v1.0.0 is on a commit of main
  [PASS] v1.0.0 is pushed to GitHub
== Whole history
  [PASS] every commit message follows the rules (Git's own Merge/Revert messages are allowed)
  [PASS] nothing left uncommitted
  [PASS] main on GitHub is the same as your main (everything pushed)
== LAB01-SUMMARY.md
  [PASS] no TODO left

33 passed, 0 failed
```

Note: after pasting this output, `./scripts/check.sh all` shows 32 passed, 1 failed. The one FAIL is the summary check flagging line 184 of this file, which is the pasted `[PASS] no TODO left` line itself (it contains the word TODO). Every TODO has been filled in.

---

## Use of AI tools

<!-- Say which tool you used and for what, or write "None". -->
Claude (Anthropic) was used throughout. It explained the steps, and for steps 2 to 5 it ran the Git and GitHub commands in my Ubuntu (WSL) terminal on my request: the hook tests, the teammate clone and conflict resolution, the pull request with its review comment, reply and merge (through the GitHub API with my login), and the v1.0.0 tag. It also wrote the answers and filled in this summary from that real output. Step 1 and setup I typed myself with its instructions.

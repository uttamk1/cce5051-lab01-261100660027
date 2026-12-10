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
| `added new event` | TODO |
| `Feat: add an event` | TODO |
| `feat(events): add a long list of every single event that the cloud club is planning for this term` | TODO |
| `fix(events): sort events by day` | TODO |

**`git ls-files -s .githooks`:**

```text
TODO
```

**In your own words: why does a teammate who clones your repository not get your hooks automatically, and what one command do they need to run?**
TODO

## Step 3 · A teammate pushes first

**The error `git push` printed when it was rejected:**

```text
TODO
```

**The conflict as Git left it in `events.py` (with the marker lines):**

```text
TODO
```

**`git log --oneline --graph -5` after you pushed the merge:**

```text
TODO
```

**In your own words: why was your push rejected, and why did `git pull` stop with a conflict instead of merging on its own?**
TODO

## Step 4 · A pull request

**Link to your merged pull request:** TODO

**Who reviewed it, and what did they ask for?** TODO

**`git log --oneline --graph -5` on main after `git pull`:**

```text
TODO
```

## Step 5 · A release, and which workflow you used

**`git show v1.0.0 --stat` (first 12 lines are enough):**

```text
TODO
```

**Which workflow did this repository follow today: trunk-based development, GitHub flow or GitFlow? Give two facts from your history that show it.**
TODO

**A team ships a desktop app once every three months, and shops keep using old versions for a year. Which workflow would you choose for them, and why?**
TODO

## Step 6 · Self-check

**Output of `./scripts/check.sh all`:**

```text
TODO
```

---

## If you finished early (optional)

<!-- Delete this section if you did not do it. -->

**Stretch A · main is protected. The error a direct `git push` to main printed:**

```text
TODO
```

**Stretch B · the commit `git revert` made, and why revert suits a branch others already pulled:**
TODO

## Use of AI tools

<!-- Say which tool you used and for what, or write "None". -->
TODO

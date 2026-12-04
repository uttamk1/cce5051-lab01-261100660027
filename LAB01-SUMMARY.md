# Lab 01 · Advanced Git: Summary

<!--
How to fill this in
- Replace every TODO. `./scripts/check.sh summary` lists any you missed.
- Paste REAL output from your terminal inside ```text blocks. Trim long output, but don't edit it.
- "What happened and why" must be in your own words: 2–5 sentences that explain, not describe.
-->

- **Name:** Uttam K
- **ID:** 261100660027
- **Repository:** https://github.com/uttamk1/cce5051-lab01-261100660027  <!-- e.g. https://github.com/<user>/cce5051-lab01-<id> -->
- **Final commit:** idk  <!-- `git log -1 --format=%H` of your last commit -->
- **Git version:** 2.46.0  <!-- `git --version` on the lab machine -->

---

## Exercise 1 · Anatomy of a conflict

**Conflicted `team.md` (with diff3 markers):**

```
# Team

<<<<<<< HEAD
Lead: Ravi
||||||| 8a84caf
Lead: TBD
=======
Lead: Asha
>>>>>>> feature/lead
Repo: cce5051
```
**What base / ours / theirs represented here:** 

base - the last commit ( 8a84caf)that both branches shared where Lead: TBD
ours - main which changed the line  to Lead: Ravi
theirs - feature/lead which changed the line to Lead: Asha
Why it conflicted: both sides changed the same line away from the base in different ways, so Git couldn't choose

**What `git merge --abort` restored and why it was safe:** 

restored team.md to Lead: Ravi with no markers, main stayed at "Set lead to ravi"
it was safe because, the merge hadnt created a commit yet and our working tree was clean before we started.

## Exercise 2 · Multi-file conflicts

**The `inventory.py` conflict as Git showed it:**

```text
<<<<<<< HEAD
def total_value(items, discount_pct=0):
    """Return the total value of (price, qty) items after a percentage discount."""
    subtotal = sum(line_total(p, q) for p, q in items)
    return round(subtotal * (100 - discount_pct) / 100, 2)
||||||| 4920ff2
def total_value(items):
    """Return the total value of (price, qty) items."""
    return sum(line_total(p, q) for p, q in items)
=======
def total_value(items, tax_pct=0):
    """Return the total value of (price, qty) items including sales tax."""
    subtotal = sum(line_total(p, q) for p, q in items)
    return round(subtotal * (100 + tax_pct) / 100, 2)
>>>>>>> feature/tax
```

**My final `total_value`:**

```python
def total_value(items, discount_pct = 0, tax_pct = 0):
    subtotal = sum(line_total(p,q) for p,q in items)
    discounted = round(subtotal * (100 - discount_pct) / 100, 2)
    return round(discounted * (100  + tax_pct)/100 , 2)
```

**Why side-picking would have been wrong for `config.ini`:** main had the right currency INR but old threshold 5 but feature/tax had correct threshold 3 but wrong currency EUR , choosing either would be wrong so we had to combine

**`git lg` after the merge and `./scripts/check.sh ex02`:**

```text
*   ccfb7a2 (HEAD -> main) Merge branch 'feature/tax'
|\  
| * a1b1c94 (feature/tax) Add sales tax support
* | 7991d1f Add percentage discount support
|/  
* 4920ff2 Initial inventory module
== ex02 · multi-file conflicts
  [PASS] main tip is a merge of feature/tax
  [PASS] no conflict markers on main
  [PASS] no merge in progress and working tree clean
  [PASS] test_inventory.py passes
  [PASS] both test_discount and test_tax kept
  [PASS] discount AND tax both applied (100, -10%, +18% = 106.2)
  [PASS] config.ini: currency = INR (main) and threshold = 3 (tax team)
  [PASS] README keeps both the Discounts and Tax sections

Result: 8 passed, 0 failed  (git 2.34.1)
```

## Exercise 3 · Rebase with repeated conflicts

**Where the rebase stopped, and why commit B didn't:** TODO

**What *ours* / *theirs* meant at stop 1:** TODO

**`git range-diff main ORIG_HEAD HEAD`:**

```text
TODO
```

**Meaning of the `=` and `!` lines:** TODO

## Exercise 4 · Reset vs revert

| Mode | What it did in this exercise |
|---|---|
| `--soft` | TODO |
| `--mixed` | TODO |
| `--hard` | TODO |

**Why the bug fix had to be a revert:** TODO

**Final `git lg`:**

```text
TODO
```

## Exercise 5 · Disaster recovery with reflog

**The reflog I used (lines I relied on marked with `<==`):**

```text
TODO
```

**Recovery commands:**

```bash
TODO
```

**Why the deleted branch was still recoverable:** TODO

**One loss the reflog cannot recover:** TODO

## Exercise 6 · Interactive rebase

**Part A: the todo list I used:**

```text
TODO
```

**Before / after `git log --oneline main..` and the tree ids:**

```text
TODO
```

**Why equal tree ids matter:** TODO

**Part B: reflog line and command used:** TODO

**When I'd use `squash` instead of `fixup`:** TODO

## Exercise 7 · `rebase --onto` & `--force-with-lease`

**`git lg` before and after `--onto`:**

```text
TODO
```

**The `--force-with-lease` rejection message:**

```text
TODO
```

**What `--force` would have destroyed:** TODO

## Exercise 8 · Merge vs rebase strategies

**Graph of try-noff / try-squash / try-ff:**

```text
TODO
```

| Strategy | History shape | Keeps individual commits? | Easy to revert a whole feature? |
|---|---|---|---|
| Merge commit (`--no-ff`) | TODO | TODO | TODO |
| Rebase + fast-forward | TODO | TODO | TODO |
| Squash | TODO | TODO | TODO |

## Exercise 9 · Capstone: worktrees & parallel agents

**`git worktree list` with all four worktrees, and the "already used by worktree" error:**

```text
TODO
```

**Strategy I chose to integrate the agents' work, and why:** TODO

**Billing's wrong base: what goes wrong and how I fixed it:** TODO

**Final `git lg` of main:**

```text
TODO
```

## Evidence tasks

- **E1 merge commit (hash):** TODO
- **E2 pull request URL and merge button used:** TODO

**`./scripts/check.sh all` and `./scripts/check.sh evidence`:**

```text
TODO
```

---

## Discussion questions

**D1. Merge vs rebase.** A team of 6 developers ships a service several times a week. Which
integration strategy would you recommend for feature branches, and why? What does the team give
up with your choice?

TODO

**D2. The golden rule.** State the golden rule of rebasing in your own words. Describe one
situation where breaking it is acceptable, and what the team must do to make it safe.

TODO

**D3. `--force-with-lease`.** Explain exactly what the "lease" checks, and describe a situation
where even `--force-with-lease` can overwrite a colleague's work.

TODO

**D4. Worktrees and AI agents.** You are running three AI coding agents in parallel on one
repository. Why are worktrees a better fit than three clones? What new risk do they introduce,
and how would you manage it?

TODO

**D5. Recovery.** A teammate says *"I ran `git reset --hard` and lost a day's work"*. What
questions do you ask first, and what will you try, in order?

TODO

---

## Declaration

- **AI assistance used:** <yes>  
- **If yes, which tool and for what:** Claude, to explain Git concepts and conflict markers, help with WSL/VS Code setup, and review my written answers.

I confirm that all command output above was produced in my own terminal, and the explanations are
my own.

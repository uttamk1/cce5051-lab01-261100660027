# Merge strategy

PR #2 is merged with "Create a merge commit".
Why: It keeps every commit of the branch and adds one merge commit, so the graph shows exactly where the PR came in.
PR #1 used "Rebase and merge" for comparison: Rebase and merge kept the history linear but left no merge commit, so the graph doesn't show that a PR happened.
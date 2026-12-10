#!/usr/bin/env bash
# CCE 5051 · Lab 01 · Git in practice: self-check
#
#   ./scripts/check.sh step2     # check one step (setup, step1 ... step5)
#   ./scripts/check.sh all       # check every step and the summary
#   ./scripts/check.sh summary   # list the TODOs left in LAB01-SUMMARY.md
#
# A PASS is only a hint that a step is done. It gives no marks: your instructor reads your
# repository and your summary.
set -u

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT" || exit 1
PASS=0; FAIL=0

ok() {   # ok "description" 'shell condition'
  if eval "$2" >/dev/null 2>&1; then
    printf '  [PASS] %s\n' "$1"; PASS=$((PASS + 1))
  else
    printf '  [FAIL] %s\n' "$1"; FAIL=$((FAIL + 1))
  fi
}

# Same rule as the commit-msg hook in step 2
PATTERN='^(feat|fix|docs|style|refactor|test|chore|ci|build|perf|revert)(\([a-z0-9-]+\))?!?: [a-z](.*[^.])?$'

root() { git rev-list --max-parents=0 HEAD | tail -n 1; }          # the template's first commit
mine() { git rev-list "$(root)..HEAD"; }                            # every commit after it
subjects() { git log --format=%s "$(root)..HEAD"; }
has_commit() { subjects | grep -Eq "$1"; }
mode_of() { git ls-files -s -- "$1" | cut -d' ' -f1; }

# A merge commit on main whose two sides both changed events.py since their merge base
conflict_merge() {
  local m p1 p2 base
  for m in $(git rev-list --merges "$(root)..HEAD"); do
    p1=$(git rev-parse "$m^1"); p2=$(git rev-parse "$m^2")
    base=$(git merge-base "$p1" "$p2") || continue
    if git diff --name-only "$base" "$p1" | grep -qx events.py &&
       git diff --name-only "$base" "$p2" | grep -qx events.py; then
      git log -1 --format=%s "$m" | grep -q '^Merge branch' && return 0
    fi
  done
  return 1
}

# A merged pull request that brought at least two commits into main
pr_with_review() {
  local m
  for m in $(git log --merges --format="%H" --grep="^Merge pull request #" "$(root)..HEAD"); do
    [ "$(git rev-list --count "$m^1..$m^2")" -ge 2 ] && return 0
  done
  return 1
}

# Run the committed commit-msg hook on a message; succeeds if the hook accepts it
hook_accepts() {
  local tmp rc; tmp="$(mktemp -d)"
  git show HEAD:.githooks/commit-msg > "$tmp/hook" 2>/dev/null || { rm -rf "$tmp"; return 2; }
  printf '%s\n' "$1" > "$tmp/msg"
  sh "$tmp/hook" "$tmp/msg"; rc=$?
  rm -rf "$tmp"; return $rc
}

# Succeeds if the committed commit-msg hook exists and refuses the message
hook_refuses() { hook_accepts "$1"; [ $? -eq 1 ]; }

# Run the committed pre-commit hook in a scratch repository with .env staged; succeeds if it refuses
precommit_refuses_env() {
  local tmp rc; tmp="$(mktemp -d)"
  git show HEAD:.githooks/pre-commit > "$tmp/hook" 2>/dev/null || { rm -rf "$tmp"; return 1; }
  ( cd "$tmp" && git init -q repo && cd repo && echo "API_KEY=x" > .env && git add -f .env &&
    sh ../hook ) >/dev/null 2>&1; rc=$?
  rm -rf "$tmp"; [ $rc -ne 0 ]
}

all_messages_follow_rules() {
  local bad
  bad=$(subjects | grep -Ev "$PATTERN" | grep -Ev '^(Merge|Revert) ')
  if [ -n "$bad" ]; then
    printf '         these messages break the rules:\n'; printf '           %s\n' "$bad" | head -5
    return 1
  fi
}

check_setup() {
  echo "== Setup"
  ok "this folder is a Git repository with a GitHub remote named origin" \
     'git config remote.origin.url | grep -q "github.com.*cce5051-lab01-"'
  ok "user.name and user.email are set" \
     '[ -n "$(git config user.name)" ] && [ -n "$(git config user.email)" ]'
  ok "git pull is set to merge (pull.rebase false)" \
     '[ "$(git config pull.rebase)" = false ]'
}

check_step1() {
  echo "== Step 1 · Commits that tell a story"
  ok "the typo is fixed: events.py says Hackathon kick-off" 'grep -q "Hackathon kick-off" events.py'
  ok "a fix commit and a feat commit exist" 'has_commit "^fix" && has_commit "^feat"'
  ok ".gitignore lists .env" 'grep -qx "\.env" .gitignore'
  ok ".env was never committed" '! git log --all --format= --name-only | grep -qx "\.env"'
}

check_step2() {
  echo "== Step 2 · A commit hook the whole team shares"
  ok "core.hooksPath is .githooks" '[ "$(git config core.hooksPath)" = .githooks ]'
  ok ".githooks/commit-msg is committed as executable (100755)" '[ "$(mode_of .githooks/commit-msg)" = 100755 ]'
  ok ".githooks/pre-commit is committed as executable (100755)" '[ "$(mode_of .githooks/pre-commit)" = 100755 ]'
  ok ".gitattributes forces LF line endings for the hooks" \
     'git show HEAD:.gitattributes | grep -Eq "^\.githooks/\* .*eol=lf"'
  ok "README.md tells teammates to run git config core.hooksPath .githooks" \
     'grep -q "core.hooksPath .githooks" README.md'
  ok "commit-msg refuses: added new event" 'hook_refuses "added new event"'
  ok "commit-msg refuses a subject longer than 72 characters" \
     'hook_refuses "feat(events): add a long list of every single event that the cloud club is planning for this term"'
  ok "commit-msg accepts: fix(events): sort events by day" 'hook_accepts "fix(events): sort events by day"'
  ok "commit-msg accepts Git's own merge messages" "hook_accepts \"Merge branch 'main'\""
  ok "pre-commit refuses a staged .env file" 'precommit_refuses_env'
}

check_step3() {
  echo "== Step 3 · A teammate pushes first"
  ok "main has a merge commit that joined two changes to events.py" 'conflict_merge'
  ok "events.py has no conflict markers left" '! grep -Eq "^(<<<<<<<|=======|>>>>>>>)" events.py'
  ok "the resolved line keeps both changes: Thu and Room 101" \
     'grep -q "(\"Thu\", \"Placement talk, 10 am, Room 101\")" events.py'
  ok "python3 events.py still runs" 'python3 events.py'
}

check_step4() {
  echo "== Step 4 · A pull request"
  ok "main has the merge commit from your pull request" 'has_commit "^Merge pull request #[0-9]+ from "'
  ok "a pull request had at least two commits (your change and the review fix)" 'pr_with_review'
  ok "events.py has a count function with a docstring" \
     'grep -q "^def count(" events.py && grep -A1 "^def count(" events.py | grep -q "\"\"\""'
  ok "main is the only local branch left" '[ "$(git for-each-ref --format=x refs/heads | wc -l)" -eq 1 ]'
  ok "no deleted GitHub branches are still listed (git fetch --prune)" \
     '[ -z "$(git for-each-ref --format="%(refname)" refs/remotes/origin | grep -Ev "/(main|HEAD)$")" ]'
}

check_step5() {
  echo "== Step 5 · A release"
  ok "the tag v1.0.0 exists and is annotated" '[ "$(git cat-file -t v1.0.0)" = tag ]'
  ok "v1.0.0 is on a commit of main" 'git merge-base --is-ancestor v1.0.0 HEAD'
  ok "v1.0.0 is pushed to GitHub" 'git ls-remote --tags origin refs/tags/v1.0.0 | grep -q v1.0.0'
}

check_history() {
  echo "== Whole history"
  ok "every commit message follows the rules (Git's own Merge/Revert messages are allowed)" \
     'all_messages_follow_rules'
  ok "nothing left uncommitted" '[ -z "$(git status --porcelain)" ]'
  ok "main on GitHub is the same as your main (everything pushed)" \
     'git fetch -q origin && [ "$(git rev-parse HEAD)" = "$(git rev-parse origin/main)" ]'
}

check_summary() {
  echo "== LAB01-SUMMARY.md"
  local left
  left=$(grep -n "TODO" LAB01-SUMMARY.md | grep -v "Replace every TODO" | grep -v "lists the ones you missed")
  if [ -z "$left" ]; then
    printf '  [PASS] no TODO left\n'; PASS=$((PASS + 1))
  else
    printf '  [FAIL] TODO left on these lines:\n'; printf '%s\n' "$left" | head -n 12 | sed 's/^/           line /' | cut -c1-90
    [ "$(printf '%s\n' "$left" | wc -l)" -gt 12 ] && printf '           ... and more\n'
    FAIL=$((FAIL + 1))
  fi
}

case "${1:-all}" in
  setup) check_setup ;;
  step1) check_step1 ;;
  step2) check_step2 ;;
  step3) check_step3 ;;
  step4) check_step4 ;;
  step5) check_step5 ;;
  summary) check_summary ;;
  all) check_setup; check_step1; check_step2; check_step3; check_step4; check_step5; check_history; check_summary ;;
  *) echo "usage: $0 [setup|step1|step2|step3|step4|step5|summary|all]"; exit 2 ;;
esac

echo
echo "$PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ]

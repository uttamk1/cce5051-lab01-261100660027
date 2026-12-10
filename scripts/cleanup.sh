#!/usr/bin/env bash
# CCE 5051 · Lab 01: remove your work and your GitHub sign-in from this shared lab machine.
# Run it as the very last step, after you have submitted your repository URL:
#   bash scripts/cleanup.sh
set -u

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TEAMMATE="$HOME/lab01-teammate"
cd "$REPO_ROOT" || exit 1

echo "Checking that everything is on GitHub ..."
if ! git fetch -q origin; then
  echo "Could not reach GitHub. Fix the network first, or your work may be lost." >&2; exit 1
fi
problems=""
[ -n "$(git status --porcelain)" ] && problems="$problems\n  - you have changes that are not committed"
[ "$(git rev-parse HEAD)" != "$(git rev-parse origin/main 2>/dev/null)" ] && \
  problems="$problems\n  - your main is not the same as main on GitHub (did you push?)"
for t in $(git tag); do
  git ls-remote --tags origin "refs/tags/$t" | grep -q . || problems="$problems\n  - tag $t is not pushed"
done
if [ -n "$problems" ]; then
  printf "Not removing anything yet:%b\n" "$problems"
  echo "Commit and push, then run this script again."; exit 1
fi
echo "Everything is pushed."

echo
echo "This will delete:"
echo "  $REPO_ROOT"
[ -d "$TEAMMATE" ] && echo "  $TEAMMATE"
echo "  the GitHub token Git keeps in memory, and your name and email in Git's global settings"
printf "Type yes to go on: "
read -r answer
[ "$answer" = yes ] || { echo "Nothing removed."; exit 1; }

git credential-cache exit 2>/dev/null || true
git config --global --unset user.name  || true
git config --global --unset user.email || true
git config --global --unset credential.helper || true
cd "$HOME" || exit 1
rm -rf "$TEAMMATE" "$REPO_ROOT"

echo
echo "Done. Last step: on github.com delete the token you made for this lab:"
echo "  Settings -> Developer settings -> Personal access tokens -> Fine-grained tokens -> Delete"

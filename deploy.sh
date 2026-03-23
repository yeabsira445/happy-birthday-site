#!/usr/bin/env bash
# Simple deploy helper using GitHub CLI and git
# Requirements: git, gh (GitHub CLI) authenticated, bash

set -e

REPO_NAME=${1:-happy-birthday-site}
REMOTE=${2:-origin}

echo "Initializing git repository (if none)..."
git init || true
git add .
git commit -m "Finish site + add deploy helpers" || echo "Nothing to commit"

if ! gh repo view "$REPO_NAME" >/dev/null 2>&1; then
  echo "Creating repo on GitHub: $REPO_NAME"
  gh repo create "$REPO_NAME" --public --source=. --remote=$REMOTE --push
else
  echo "Repo exists. Ensure remote '$REMOTE' is set and push manually: git push -u $REMOTE main"
fi

echo "Done. GitHub Actions will deploy to Pages on push to main."

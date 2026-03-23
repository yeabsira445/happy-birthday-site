#!/usr/bin/env bash
# publish_all.sh
# Commits local changes, attempts to create/push repo with GitHub CLI,
# then falls back to SFTP (if env vars provided) and Netlify (if env vars provided).

set -e

echo "Preparing repository..."
if [ -z "$(git rev-parse --is-inside-work-tree 2>/dev/null)" ]; then
  git init
fi
git add .
git commit -m "Finish site + add deploy helpers" || echo "Nothing to commit"

if command -v gh >/dev/null 2>&1; then
  REPO_NAME=${1:-happy-birthday-site}
  echo "Creating/pushing repo '$REPO_NAME' via gh..."
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push || echo "gh create/push failed or repo exists"
else
  echo "gh CLI not found. Set up a remote and push manually: git remote add origin <url> && git branch -M main && git push -u origin main"
fi

# Optional SFTP upload if SFTP env vars are set
if [ -n "$SFTP_HOST" ] && [ -n "$SFTP_USER" ] && [ -n "$SFTP_REMOTE" ]; then
  echo "Uploading via scp to $SFTP_USER@$SFTP_HOST:$SFTP_REMOTE"
  if [ -n "$SFTP_KEY" ]; then
    scp -i "$SFTP_KEY" -P "${SFTP_PORT:-22}" -r ./* "$SFTP_USER@$SFTP_HOST:$SFTP_REMOTE"
  else
    scp -P "${SFTP_PORT:-22}" -r ./* "$SFTP_USER@$SFTP_HOST:$SFTP_REMOTE"
  fi
fi

# Optional Netlify deploy
if command -v netlify >/dev/null 2>&1 && [ -n "$NETLIFY_AUTH_TOKEN" ] && [ -n "$NETLIFY_SITE_ID" ]; then
  echo "Deploying to Netlify site $NETLIFY_SITE_ID..."
  netlify deploy --auth "$NETLIFY_AUTH_TOKEN" --site "$NETLIFY_SITE_ID" --dir . --prod
fi

echo "All done."

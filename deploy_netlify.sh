#!/usr/bin/env bash
# Deploy to Netlify using netlify-cli
# Requirements: node, npm, netlify-cli (npm i -g netlify-cli)
# Usage: NETLIFY_AUTH_TOKEN=... NETLIFY_SITE_ID=... ./deploy_netlify.sh

set -e

if ! command -v netlify >/dev/null 2>&1; then
  echo "netlify CLI not found. Install with: npm i -g netlify-cli"
  exit 1
fi

if [ -z "$NETLIFY_AUTH_TOKEN" ] || [ -z "$NETLIFY_SITE_ID" ]; then
  echo "Please set NETLIFY_AUTH_TOKEN and NETLIFY_SITE_ID environment variables."
  exit 1
fi

echo "Deploying to Netlify site $NETLIFY_SITE_ID..."
netlify deploy --auth "$NETLIFY_AUTH_TOKEN" --site "$NETLIFY_SITE_ID" --dir . --prod

echo "Netlify deploy finished."

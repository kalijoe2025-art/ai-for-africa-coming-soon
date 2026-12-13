#!/usr/bin/env bash
# Deploys this folder to Cloudflare Pages (project: tribeaffiliate).
# First time only:  npx wrangler login
set -euo pipefail
cd "$(dirname "$0")"
npx --yes wrangler pages project create tribeaffiliate --production-branch main 2>/dev/null || true
npx --yes wrangler pages deploy ./public --project-name tribeaffiliate --branch main

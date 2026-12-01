#!/usr/bin/env sh
set -eu
npm install --package-lock-only --ignore-scripts --no-audit --no-fund
echo "Generated package-lock.json. Commit it before onboarding/scanning."

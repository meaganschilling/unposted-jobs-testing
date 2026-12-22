#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Error: not a git repository." >&2
  exit 1
fi

git add coffee_shop_test_feed.xml
if git diff --cached --quiet; then
  echo "No changes to coffee_shop_test_feed.xml — feed URL already has the latest version."
  exit 0
fi

git commit -m "Update coffee shop test feed"
git push
echo "Done. Paradox can use the same feed URL with your latest XML."
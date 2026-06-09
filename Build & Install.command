#!/usr/bin/env bash
# Build & Install.command — double-click to rebuild ClaudeUsageMonitor and
# reveal the freshly built DMG in Finder, ready to drag into /Applications.
set -euo pipefail

# Resolve the repo root from this file's location, so it works no matter where
# it's double-clicked from.
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO_DIR"

# Pick up the version from the README's top heading (e.g. "… · v2.2.1"),
# falling back to build.sh's own default if it can't be found.
VERSION="$(grep -m1 -oE 'v[0-9]+\.[0-9]+\.[0-9]+' README.md 2>/dev/null | head -n1 | tr -d 'v' || true)"

if [[ -n "$VERSION" ]]; then
  ./scripts/build.sh --version "$VERSION"
else
  ./scripts/build.sh
fi

echo ""
echo "▸ Opening the dist folder…"
open "$REPO_DIR/dist"

echo ""
echo "Done. Quit the running app, then drag the new ClaudeUsageMonitor into Applications."

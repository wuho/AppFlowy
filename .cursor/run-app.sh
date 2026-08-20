#!/usr/bin/env bash
# Launch the built AppFlowy Linux desktop app on the environment display.
# Requires `.cursor/install.sh` to have completed successfully.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

BUNDLE="$REPO_ROOT/frontend/app_flowy/build/linux/x64/debug/bundle"
if [ ! -x "$BUNDLE/app_flowy" ]; then
  echo "Build not found. Run: bash .cursor/install.sh" >&2
  exit 1
fi

export DISPLAY="${DISPLAY:-:1}"
cd "$BUNDLE"
exec ./app_flowy "$@"

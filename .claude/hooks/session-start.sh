#!/bin/bash
set -euo pipefail

# Only run in Claude Code on the web (remote) sessions.
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

# Install dependencies. .npmrc enables legacy-peer-deps for React 19 RC.
# npm install (not ci) so the cached container layer can be reused.
npm install

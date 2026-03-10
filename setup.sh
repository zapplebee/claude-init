#!/bin/bash
set -e

# Bootstrap: install Bun, then hand off to TypeScript
if ! command -v bun &>/dev/null; then
  echo "==> Installing Bun..."
  curl -fsSL https://bun.sh/install | bash
  export PATH="$HOME/.bun/bin:$PATH"
fi

echo "==> Running setup..."
bun run "$(dirname "$0")/setup.ts"

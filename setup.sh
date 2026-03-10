#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Configuring unattended-upgrades..."
bash "$SCRIPT_DIR/install-unattended-upgrades.sh"

echo "==> Creating claude user..."
bash "$SCRIPT_DIR/make-claude-user.sh"

echo "==> Installing build tools and Bun..."
bash "$SCRIPT_DIR/install-build-tools.sh"

echo "==> Installing Docker..."
bash "$SCRIPT_DIR/install-docker.sh"

echo "==> Installing tmux..."
bash "$SCRIPT_DIR/install-tmux.sh"

echo "==> Testing Docker..."
bash "$SCRIPT_DIR/test-docker.sh"

echo ""
echo "Setup complete."
echo "  - Log out and back in (or run 'newgrp docker') to use Docker as zac without sudo."
echo "  - Run 'tailscale up' and follow the auth URL to join your Tailscale network."

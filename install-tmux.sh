#!/bin/bash
set -e

echo "Installing tmux..."

apt-get update -qq
apt-get install -y tmux

# Basic tmux config for zac if not already present
TMUX_CONF="/home/zac/.tmux.conf"
if [ ! -f "$TMUX_CONF" ]; then
  cat > "$TMUX_CONF" <<'EOF'
# Use screen-style prefix
set -g prefix C-a
unbind C-b
bind C-a send-prefix

# Start windows and panes at 1
set -g base-index 1
setw -g pane-base-index 1

# Enable mouse support
set -g mouse on

# Increase scrollback
set -g history-limit 10000

# 256 color support
set -g default-terminal "screen-256color"
EOF
  chown zac:zac "$TMUX_CONF"
fi

echo "tmux installed."

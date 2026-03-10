import { $ } from "bun";

console.log("==> Installing tmux...");

await $`apt-get update -qq`;
await $`apt-get install -y tmux`;

const tmuxConf = "/home/zac/.tmux.conf";
if (!(await Bun.file(tmuxConf).exists())) {
  await Bun.write(
    tmuxConf,
    `# Use screen-style prefix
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
`
  );
  await $`chown zac:zac ${tmuxConf}`;
}

console.log("tmux installed.");

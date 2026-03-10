# claude-init

Scripts to provision a new Linux machine as a sandbox for Claude.

## What it does

- Configures automatic security updates via `unattended-upgrades`
- Creates a `claude` system user with passwordless sudo, locked password, and SSH access denied
- Allows `zac` to run commands as `claude` via `sudo -u claude`
- Installs build-essential and Bun
- Installs Docker Engine and adds both `zac` and `claude` to the `docker` group
- Installs tmux with a sane default config
- Verifies the setup with a cowsay container

## Usage

```bash
sudo bash setup.sh
```

Then log out and back in (or run `newgrp docker`) to use Docker as `zac` without sudo.

## Scripts

| Script | Description |
|--------|-------------|
| `setup.sh` | Main entrypoint — runs all scripts in order |
| `install-unattended-upgrades.sh` | Configures automatic security and system updates |
| `make-claude-user.sh` | Creates the `claude` user and configures sudo/SSH |
| `install-build-tools.sh` | Installs build-essential and Bun |
| `install-docker.sh` | Installs Docker Engine and sets up group membership |
| `install-tmux.sh` | Installs tmux with default config for zac |
| `test-docker.sh` | Smoke test — runs cowsay in a container |

## Requirements

- Ubuntu 24.04 (Noble)
- x86_64
- A `zac` user account

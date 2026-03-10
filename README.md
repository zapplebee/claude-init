# claude-init

Scripts to provision a new Linux machine as a sandbox for Claude.

## What it does

- Creates a `claude` system user with passwordless sudo, locked password, and SSH access denied
- Allows `zac` to run commands as `claude` via `sudo -u claude`
- Installs Docker Engine and adds both `zac` and `claude` to the `docker` group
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
| `make-claude-user.sh` | Creates the `claude` user and configures sudo/SSH |
| `install-docker.sh` | Installs Docker Engine and sets up group membership |
| `test-docker.sh` | Smoke test — runs cowsay in a container |

## Requirements

- Ubuntu 24.04 (Noble)
- x86_64
- A `zac` user account

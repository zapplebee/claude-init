# Setup Guide for Humans

## 1. Clone this repo

```bash
git clone https://github.com/zapplebee/claude-init.git
cd claude-init
```

## 2. Run setup

```bash
sudo bash setup.sh
```

This configures automatic updates, creates the `claude` user, installs build tools, Bun, Docker, and tmux, and runs a quick smoke test.

## 3. Authenticate Tailscale

```bash
sudo tailscale up
```

Open the URL it prints on your phone or another device and approve the machine in your Tailscale account.

## 4. Re-login

Log out and back in so your `docker` group membership takes effect.

```bash
exit
# reconnect via SSH, then optionally start a tmux session:
tmux new -s main
```

That's it. Claude can take it from here.

#!/bin/bash
set -e

# Create claude user with no login shell
useradd -r -s /usr/sbin/nologin claude

# Lock the claude account password
passwd -l claude

# Give claude passwordless sudo
echo "claude ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/claude

# Let zac run commands as claude without a password
echo "zac ALL=(claude) NOPASSWD:ALL" > /etc/sudoers.d/zac-as-claude

# Deny SSH access for claude explicitly
echo "DenyUsers claude" >> /etc/ssh/sshd_config

# Reload SSH daemon
systemctl reload sshd

echo "Done. Run privileged commands via: sudo -u claude sudo <command>"

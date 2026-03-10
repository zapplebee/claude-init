#!/bin/bash
set -e

echo "==> Creating claude user..."

useradd -r -s /usr/sbin/nologin claude
passwd -l claude
echo "claude ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/claude
echo "zac ALL=(claude) NOPASSWD:ALL" > /etc/sudoers.d/zac-as-claude
echo "DenyUsers claude" >> /etc/ssh/sshd_config
systemctl reload sshd

echo "claude user created."

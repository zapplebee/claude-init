#!/bin/bash
set -e

echo "==> Installing build-essential..."
apt-get update -qq
apt-get install -y build-essential

echo "==> Installing Bun..."
curl -fsSL https://bun.sh/install | bash

echo "build tools installed."

#!/bin/bash
set -e

echo "==> Testing Docker with cowsay..."

sudo -u claude docker run --rm ubuntu:24.04 bash -c \
  "apt-get update -qq && apt-get install -y -qq cowsay > /dev/null && /usr/games/cowsay 'moo'"

echo "Docker is working."

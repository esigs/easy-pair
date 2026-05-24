#!/bin/sh
set -e

REPO="${1:?Usage: ./launch.sh /path/to/repo}"

docker run --rm -it \
  -v "$REPO":/repo \
  -v ~/.config/nvim:/root/.config/nvim:ro \
  -v ~/.tmux.conf:/root/.tmux.conf:ro \
  -v ~/.ssh/pairedkeys:/root/.ssh/authorized_keys:ro \
  easy-pair

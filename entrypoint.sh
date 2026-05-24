#!/bin/sh
set -e

REPO_DIR="/repo"
cd "$REPO_DIR"

# Start a shared tmux session in the background
tmux new-session -d -s pair

# Start sshd
/usr/sbin/sshd

# Attach the host to the shared tmux session
exec tmux attach -t pair

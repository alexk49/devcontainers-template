#!/bin/bash
set -e

USERNAME=dev
HOME_DIR=/home/$USERNAME
WORKSPACE=/workspace

echo "Container starting as $(whoami)"

# Ensure workspace exists and is writable
mkdir -p "$WORKSPACE"
sudo chown -R "$USERNAME:$USERNAME" "$WORKSPACE"

# Run project install if present
if [ -f "$WORKSPACE/.devcontainer/dockeronly-install.sh" ]; then
  echo "Running project install.sh"
  bash "$WORKSPACE/.devcontainer/dockeronly-install.sh"
else
  echo "ℹ No project install.sh found"
fi

# Run dotfiles setup if present
if [ -f "$HOME_DIR/dotfiles/setup.sh" ]; then
  echo "Running dotfiles setup"
  bash "$HOME_DIR/dotfiles/setup.sh"
else
  echo "ℹ No dotfiles setup.sh found"
fi

exec bash

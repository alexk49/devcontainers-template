#!/bin/bash
set -e

# put together to recreate devcontainer with just docker

USERNAME=dev
HOME_DIR=/home/$USERNAME
WORKSPACE=/workspace
VENV_PATH=$WORKSPACE/.venv
NODE_VERSION=24

echo "Project install starting"

# Node / NVM install

export NVM_DIR="$HOME_DIR/.nvm"

if [ ! -d "$NVM_DIR" ]; then
  echo "installing nvm"
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
else
  echo "nvm already installed"
fi

[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"

if ! nvm ls "$NODE_VERSION" >/dev/null 2>&1; then
  echo "Installing Node $NODE_VERSION"
  nvm install "$NODE_VERSION"
else
  echo "Node $NODE_VERSION already installed"
fi

nvm alias default "$NODE_VERSION"

# Python venv setup

echo "Setting up Python virtualenv"

mkdir -p "$WORKSPACE"

if [ ! -d "$VENV_PATH" ]; then
  echo "Creating venv"
  python3 -m venv "$VENV_PATH"
else
  echo "venv already exists"
fi

"$VENV_PATH/bin/pip" install --upgrade pip

if [ -f "$WORKSPACE/requirements.txt" ]; then
  echo "Installing Python requirements"
  "$VENV_PATH/bin/pip" install -r "$WORKSPACE/requirements.txt"
else
  echo "ℹ No requirements.txt found"
fi

# Neovim config setup

echo "Ensuring Neovim config directory"

mkdir -p "$HOME_DIR/.config/nvim"
chown -R "$USERNAME:$USERNAME" "$HOME_DIR/.config"

echo "Project install complete"

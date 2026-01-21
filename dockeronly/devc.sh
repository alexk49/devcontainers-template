#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

docker build -f "$SCRIPT_DIR/Dockerfile" -t ubuntu-dev-img .

docker run -it \
    --init \
    --name "ubuntu-dev" \
    --volume "$PWD:/workspace" \
    --volume node_modules:/workspace/node_modules \
    --volume .venv:/workspace/.venv \
    --volume "$HOME/dotfiles:/home/dev/dotfiles" \
    --publish 3000:3000 \
    ubuntu-dev-img:latest

#!/bin/bash

NODE_VERSION=24
USERNAME="dev"

echo "installing node and npm"
# set so that nvm adds to local .bashrc,
# as actual .bashrc file will get overridden in dofiles set up
PROFILE=/home/${USERNAME}/.bashrc.local
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash \

export NVM_DIR="$HOME/.nvm"

[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
nvm install "$NODE_VERSION"

VENV_PATH=/workspace/.venv
echo "setting up python requirements"
python3 -m venv ${VENV_PATH} \
 && ${VENV_PATH}/bin/pip install --upgrade pip \

if [[ -f "requirements.txt" ]]; then
    ${VENV_PATH}/bin/pip install -r requirements.txt
fi

echo "making sure nvim config dir exists"
mkdir -p /home/${USERNAME}/.config/nvim \
    && chown -R ${USERNAME}:${USERNAME} /home/${USERNAME}/.config

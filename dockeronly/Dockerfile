FROM ubuntu:22.04

ENV SHELL=/bin/bash
ENV DEBIAN_FRONTEND=noninteractive
ARG NVIM_VERSION=v0.11.5

RUN apt-get update -y && apt-get upgrade -y && apt-get install -y --no-install-recommends \
    bash \
    curl \
    sudo \
    git \
    tmux \
    python3 \
    python3-pip \
    python3-venv \
    build-essential \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN echo "Installing Neovim" \
 && curl -fL -o /tmp/nvim.tar.gz \
      https://github.com/neovim/neovim/releases/download/${NVIM_VERSION}/nvim-linux-x86_64.tar.gz \
 && tar -C /opt -xzf /tmp/nvim.tar.gz \
 && ln -s /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim \
 && rm /tmp/nvim.tar.gz

COPY dockeronly/entry.sh /usr/local/bin/entry.sh
RUN chmod +x /usr/local/bin/entry.sh

ARG USERNAME=dev
ARG USER_UID=1000
ARG USER_GID=1000

RUN groupadd --gid ${USER_GID} ${USERNAME} \
 && useradd --uid ${USER_UID} --gid ${USER_GID} -m ${USERNAME} \
 && usermod -s /bin/bash ${USERNAME} \
 && usermod -aG sudo ${USERNAME} \
 && echo "${USERNAME} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${USERNAME} \
 && chmod 0440 /etc/sudoers.d/${USERNAME}

USER ${USERNAME}

WORKDIR /workspace

ENTRYPOINT ["entry.sh"]

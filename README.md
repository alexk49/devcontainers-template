# devcontainers template

This contains a basic devcontainers template with neovim, python, and node installed that can be used with either [devpod](https://devpod.sh/) or the [devcontainers cli](https://containers.dev/) that can be used as an example when setting up devcontainers for a new project.

Dotfiles are mounted into the container from local files in ~/dotfiles and set up with a script called ~/dotfiles/setup.sh.

Basic system utilities are handled through the .devcontainers/Dockerfile and .devcontainer/devcontainers.json, and then this can be further customised by the .devcontainers/install.sh script.

Basic fastapi boilerplate and requirements.txt file has been added just for testing as well. This can be run with:

```
uvicorn app.app:app \
  --host 0.0.0.0 \
  --port 3000 \
  --reload \
  --log-level debug \
  --access-log
```

The port 3000 is exposed in the container via the devcontainers.json so it is accessible via the host as well.

The workspace folder is mounted on your local system so changes to the files within the container will also show locally but all installations and code runs within the container.

## devcontainers cli workflow

```
# install cli through npm
npm install @devcontainers/cli
```

```
# start/build container
devcontainers up --workspace-folder .
```

```
# open terminal in container
devcontainer exec --workspace-folder . bash
```

These can be stopped with usual docker commands:

```
# see running docker containers
docker ps -a 
```

```
# delete a container
docker rm -f [name-of-container]
```

## devpod workflow

Installation is based on OS and architecture, if on linux you'll want either:

```
# amd arch
curl -L -o devpod "https://github.com/loft-sh/devpod/releases/latest/download/devpod-linux-amd64" && sudo install -c -m 0755 devpod /usr/local/bin && rm -f devpod

# arm64 arch
curl -L -o devpod "https://github.com/loft-sh/devpod/releases/latest/download/devpod-linux-arm64" && sudo install -c -m 0755 devpod /usr/local/bin && rm -f devpod
```

To check your computer's architecture on Linux, run:

```
uname -m
```

If it returns x86_64, you have an AMD (x64) architecture, while arm64 indicates an ARM architecture.

Devpod works from same spec as the devcontainers.json, so same files can be used in .devcontainers folder.

```
# set up docker with devpod
devpod provider add docker

# set no ide, if you prefer dev directly in container through nvim
devpod ide use none

# build container
devpod up .

# rebuild
devpod up . --recreate

# completely reset
devpod up . --reset

# stop container
devpod stop container-name

# delete
devpod delete container-name
```

This will build container with project name as your current directory. You can then start terminal session with:

```
ssh projectname.devpod
```

# Docker only

You can create a devcontainer with just docker. This isn't fully comprehensive recreation but does give you a container you can use as a sandbox.

Start container:

```
# set up container
dockeronly/devc.sh
```

Separate install script is in .devcontainers folder to work with this. As well as /dockeronly/entry.sh and the more comprehensive dockeronly/Dockerfile

```
# start / stop container
docker start container-name
docker stop container-name
```

```
# start terminal session inside container
docker exec -it container-name bash
```

```
# destroy container
docker rm -f container-name
```

# useful ssh stuff for remote connections

If working remotely on a web application you may want to do port forwarding over ssh:

```
# assuming app is running on port 3000
ssh -L 3000:localhost:3000 ssh_server
```

If you want to push commits directly from the container you might want to forward your ssh-agent as well:

```
# start ssh agent
# should return an agent pid
eval "$(ssh-agent)"
# add key to ssh agent
# change id_ed25519 to with your actual private key file
# if it is different
ssh-add ~/.ssh/id_ed25519

# check key has been added
ssh-add -L

# start ssh session with forwarded keys
ssh -A ssh_server
```

# Fabric Minecraft Server
### Steps
| Name              | Version| Type |
| ------------------|--------|------|
| Minecraft Server  | 26.4.1 | java |
| Fabric-installer  | 2.0.0  | java |
| Fabric-loader     | 0.20.1 | java |
| Java-jre          | 27     | java |


A lightweight, self-hosted Minecraft Fabric server, DIY containerized game server running on Docker container with 
Docker Compose. The Minecraft-server-image will be downloaded via the fabric installer. The server won't boot until you 
accept the Minecraft EULA. This project was built strictly for learning purposes.

> [!NOTE]
> This project assumes you already have read the docker container and the docker compose manuel.

## Table of Contents

  - [Prerequisites](#prerequisites)
  - [Quickstart](#quickstart) 
    - [1. Clone the repository](#1-clone-the-repository)
    - [2. Read and agree EULA. Change some environment](#2copy-the-example-of-environment-file--read-and-agree-eula-change-some-environment)
    - [3. Copy and start](#3-copy-the-example-of-environment-file-and-start)
    - [4. Check server startup via docker compose](#4-check-server-startup-via-docker-compose)
    - [5. Check server startup via mcstatus](#5-check-server-startup-via-mcstatus)
    - [6. Stop and restart](#6-stop-and-restart)
- [Usage](#usage)
    - [1. Change some settings in the server properties](#1-change-some-settings-in-the-server-properties)
    - [2. Add a compatible mod to the container](#2-add-a-compatible-mod-to-the-container) 
    - [3. Change the micecraft-version](#3-change-the-micecraft-version)
    - [4. Change the limit usage of the memory](#4-change-the-limit-usage-of-the-memory)
    - [5. Remove container and network-settings](#5-remove-container-and-network-settings)
    - [6. Remove image](#6-remove-image)
    - [7. Remove volume](#7-remove-volume)
- [Repository description](#repository-description)
- [Additional Files](#explanation-of-the-additional-files)
- [Useful links](#useful-links)

## Prerequisites
back to [top](#table-of-contents)

- [Docker](https://docker.com) and [Docker Compose](https://docs.docker.com/compose/)
- [Git](https://git-scm.com/) 2.56.1 or higher
- (optional) SSH and preinstalled virtuell machine in order to host the application on it
- OCI-Compliant Container Engine (e.g. [podman](https://podman.io/), [docker-desktop](https://docs.docker.com/get-docker/desktop/), etc.)
- Editor/IDE of your choice (VSC, PyCharm, [IntelliJ](https://www.jetbrains.com/idea/) etc...)

## Quickstart
back to [top](#table-of-contents)

In order to quickly get started with the project follow these steps:

### 1. Clone the repository:

> [!CAUTION]
> Don't share any credentials or sensitive data to public repository.
> You should add sensitive files to your **.gitignore** in order to be ignored.

```bash
# SSH-method-> based on pre-shared keypair between your local-machine and the gitHub-repository
cd /home/projects
git clone git@github.com:maguess/minecraft-server.git

# HTTPS-method-> based on your user-account(username and password)
cd /home/projects
git clone https://github.com/maguess/minecraft-server.git

# navigate into the created directory
cd minecraft-server
```
### 2.Copy the example of environment file  Read and agree EULA. Change some environment:

> [!CAUTION]
> You can only run the server if you read and agree to the terms of [EULA](https://www.minecraft.net/en-us/usage-guidelines)

```bash 
# You can change some environment in the .env.example; Open the file and set the values e.g:
MC_EULA=true
MC_MEMORY=2G
MC_PORT=8888 
```
### 3. Copy the example of environment file and start:
```bash
# copy the .env.example to the .env and start docker compose
cp .env.example .env
docker compose -f docker-compose.yaml up -d --build

# you should see in the CLI with as follows after starting the server:
 ✔ Image my-mc-server-image:latest Built   5.6s
 ✔ Network minecraft_default       Created 0.1s
 ✔ Volume minecraft_data           Created 0.0s
 ✔ Container mc-server             Started
```
### 4. Check server startup via docker compose:
In order to check if the server has started or not. Use docker.
```bash
# check if the server is running
docker compose ps

# shows s list of running services
# NAME         IMAGE                       COMMAND                  SERVICE     CREATED              STATUS              PORTS
#mc-server     my-mc-server-image:latest   "/minecraft-server/e…"   mc-server   About a minute ago   Up About a minute   0.0.0.0:8888->25565/tcp, [::]:8888->25565/tcp
docker compose logs mc-server
# shows the logs of the running server, there you should see :
#..
# Done <(time in seconds)>! For help, type "help"
#..
```
### 5. Check server startup via mcstatus:
 In order to check if the server has started or not. Use the [mcstatus](https://github.com/py-mine/mcstatus)
```bash
mcstatus <your-vm-ip>:8888 status
```
### 6. Stop and restart:
```bash
# stop the container
docker compose stop

# restart the container
docker compose restart

# shows the logs of the running server, there you should see :
#..
# Done <(time in seconds)>! For help, type "help"
#..
 ```

## Usage
back to [top](#table-of-contents)
    
### 1. Change some settings in the server properties:

- open the server.properties from /data/properties,
- change some keys e.g: motd=A DIY Minecraft Server,
- Minecraft reads server.properties only once at startup.
  Editing the file while the container is running updates the file on disk, but the running process won't use the
  new settings until you restart the container (docker compose restart),

### 2. Add a compatible mod to the container:

  To add a new mod, download a compatible jar-file with Minecraft 26.4.1 and Fabric from 
  [modrinth](https://modrinth.com), then copy it into the running container and restart the server.

### 3. Change the micecraft-version:

   Currently, the Minecraft version and the Fabric loader version are set directly in the RUN command of the Dockerfile.
   If you wish to use a different version of the server, change the version numbers in that line and rebuild.
   check the reliability [hier](https://fabricmc.net/use/server/)

```bash
docker cp your-mod.jar mc-server:/server/mods/
docker compose restart mc-server
```

### 4. Change the limit usage of the memory:
back to [top](#table-of-contents)

   You can control JVM heap size using the MEMORY environment variable (set to 2G by default in docker-compose.yaml). 
   To customize this limit, modify docker-compose.yaml directly, or define MEMORY inside a .env file copied 
   from .env.example and rebuild the container

### 5. Remove container and network-settings:
```bash
docker compose down
# you should see the following screen:
# 2 [+] down 2/2
# ✔ Container mc-server       Removed   1.0s
# ✔ Network minecraft_default Removed
```

### 6. Remove image:
```bash
# Start by listing all available images, then identify the one attached to the container.
docker images

# Then remove that image
docker rmi <image ID>
```
### 7. Remove volume:
```bash
# Begin by querying all volumes to find the specific volume mounted to the minecraft-container.
docker volume ls

# Then remove that volume
docker volume rm <volume name>
```
## Repository description
back to [top](#table-of-contents)

**Project structure:**
- `minecraft-server`
  - `.idea`
  - `data`
    - [server.properties](./data/server.properties)(it is an additional-File and can be commited)
  - `docs`
    - [checklist.md](./docs/checklist.md) (Additional-File)
  - [.dockerignore](./.dockerignore)
  - `.env` (should not be committed to the repository) (it is an additional-File)
  - [.env.example](./.env.example) (it is an additional-File and can be commited)
  - `.gitignore`
  - [docker-compose.yaml](./docker-compose.yaml)
  - [Dockerfile](./Dockerfile)
  - [entrypoint.sh](./entrypoint.sh) 
  - `README.md`

This repository builds a containerized Fabric Minecraft server directly on top of a lightweight Java base image, 
avoiding bloated prebuilt server images. During the build, The jre is downloaded from docker.io, then the 
fabric-installer is downloaded to install the target Minecraft server version, and the 
fabric-api.jar mod is downloaded and placed into the mods directory. The [Dockerfile](./Dockerfile) only handles 
building the image, while [entrypoint.sh](./entrypoint.sh) takes care of runtime tasks like accepting the EULA and 
setting memory limits. Finally, the [docker-compose.yaml](./docker-compose.yaml) configuration orchestrates the built 
image under the mc-server service, binds it to port 8888, and maps a persistent Docker volume to preserve server 
configurations and world states between container restarts.

## Explanation of the Additional-Files
back to [top](#table-of-contents)

- **docs/checkliste.md:** Developer Akademie's official project requirements checklist, stored in this repository for 
  development reference only. Excluded from the production build.
- **.env.example:** Example configuration listing available environment variables. Copy this file to .env and update 
  the values for your local setup.
- **.env:** This file contains the environment variables. The container read the key:values.
   In containerized setups, the .env file defines launch settings like EULA=TRUE, 
   MEMORY=4G, VERSION, and DIFFICULTY without needing to edit the main docker-compose.yaml
- **server.properties:** The main job of server.properties in Minecraft is to store and control a 
  multiplayer server's core configuration settings in a plain-text file. Written as key=value pairs
  (with # lines treated as comments), it tells the server how to run before and during play—and usually requires a 
  server restart after edits to take effect.
  Vanilla Minecraft does not use a .env file natively (it uses server.properties)
  - **World & gameplay defaults:** 
    gamemode, difficulty, hardcore, level-name, level-seed, level-type, and generate-structures
  - **Access & security:** 
    max-players, online-mode, white-list, enforce-whitelist, spawn-protection, and op-permission-level
  - **Networking & listing:**
    server-ip, server-port (default 25565), motd (the server list message), and remote access options like RCON or query
  - **Performance & packs:**
    view-distance, simulation-distance, player-idle-timeout, and server resource-pack settings

## Useful links
back to [top](#table-of-contents)

You can read further information:

1. https://fabricmc.net/use/server/
2. https://docs.docker.com/
3. https://docker-minecraft-server.readthedocs.io/en/latest/
4. https://maven.fabricmc.net/net/fabricmc/fabric-installer/
5.https://modrinth.com/mod/fabric-api


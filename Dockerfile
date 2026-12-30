# download a JRE valid image of version 27-jre-alpine from docjerhub docker.io
FROM eclipse-temurin:27-jre-alpine

# install curl and certificates
RUN apk add --no-cache curl ca-certificates

# define a working directory 'minecraft-server'
WORKDIR /minecraft-server

# download the 'fabric-installer.jar' from the maven repository
RUN curl -o fabric-installer.jar "https://maven.fabricmc.net/net/fabricmc/fabric-installer/2.0.0/fabric-installer-2.0.0.jar"

# adapt the fabric-loader, fabric-installer andt the minecraft-server version via: https://fabricmc.net/use/server/
# see https://wiki.fabricmc.net/install
# server: Used to create the required files for a Fabric server. Accepts all options, none are required:
# -mcversion: Used to select the minecraft version, defaults to the latest stable version.
# -loader Used to select the loader version, defaults to the latest.
# -downloadMinecraft: Used to automatically download the Minecraft server jar
RUN java -jar fabric-installer.jar server -mcversion 26.4.1 -loader 0.20.1 -downloadMinecraft

# visit the website https://cdn.modrinth.com and select the deisred mod, version, loader and environment
# download the related fabric-api
# the fabric-api.jar will be downloaded and resides in the image of the container in 'minecraft-server/mods/'
RUN mkdir -p /minecraft-server/mods && \
    curl -fL -o /minecraft-server/mods/fabric-api.jar \
    'https://cdn.modrinth.com/data/P7dR8mSH/versions/PBs6hru1/fabric-api-0.170.1%2B26.4.1.jar?mr_download_reason=standalone&mr_game_version=26.4.1&mr_loader=fabric'

# remove the installer after downloding all the jars needed
RUN rm fabric-installer.jar

# copy the local file 'entrypoint.sh' to the container path '/minecraft-server/entrypoint.sh'
COPY entrypoint.sh /minecraft-server/entrypoint.sh

# change the right of execute to that file
RUN chmod +x /minecraft-server/entrypoint.sh

# set the default memory to 2 Gigabit
ENV MEMORY=2G

# set the default port to 25565
EXPOSE 25565

# execute the shell script 'entrypoint.sh' in the container
ENTRYPOINT [ "/minecraft-server/entrypoint.sh" ]
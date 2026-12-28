#!/bin/sh

set -e
# read the following environment from docker compose file
echo "starting with EULA: ${EULA}"
echo "eula=${EULA}" > eula.txt
echo the working directory is : $PWD
echo starting with maximum of memory: ${MEMORY}

# start the minecraft-server by launching the 'fabric-server-launch.jar'
exec java --enable-native-access=ALL-UNNAMED -Xmx${MEMORY} -jar fabric-server-launch.jar nogui

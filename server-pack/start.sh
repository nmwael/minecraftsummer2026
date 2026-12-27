#!/usr/bin/env bash
set -euo pipefail

JAR="libraries/net/neoforged/minecraft-server-patched/26.1.2.130/minecraft-server-patched-26.1.2.130.jar"
INSTALLER="neoforge-26.1.2.130-installer.jar"
MEMORY="${1:-4G}"

echo "==================================="
echo " Summer 2026 Survival — Server"
echo "==================================="

# 1. Install NeoForge if not already installed
if [ ! -f "$JAR" ]; then
  echo "Installing NeoForge 26.1.2.130..."
  if [ ! -f "$INSTALLER" ]; then
    echo "Downloading NeoForge installer..."
    curl -sSL -o "$INSTALLER" "https://maven.neoforged.net/releases/net/neoforged/neoforge/26.1.2.130/neoforge-26.1.2.130-installer.jar"
  fi
  java -jar "$INSTALLER" --installServer
fi

# 2. Accept EULA
if [ ! -f "eula.txt" ]; then
  echo "eula=true" > eula.txt
  echo "Accepted EULA"
fi

# 3. Start the server
echo "Starting server with NeoForge 26.1.2.130..."
exec java -Xms"$MEMORY" -Xmx"$MEMORY" \
  -XX:+UseG1GC \
  -XX:+ParallelRefProcEnabled \
  -XX:MaxGCPauseMillis=200 \
  -XX:+UnlockExperimentalVMOptions \
  -XX:+DisableExplicitGC \
  -XX:+AlwaysPreTouch \
  -XX:+UseStringDeduplication \
  -XX:+PerfDisableSharedMem \
  -XX:G1HeapRegionSize=16M \
  -XX:G1NewSizePercent=30 \
  -XX:G1MaxNewSizePercent=40 \
  -XX:G1HeapWastePercent=5 \
  -XX:G1MixedGCCountTarget=4 \
  -XX:InitiatingHeapOccupancyPercent=15 \
  -XX:G1MixedGCLiveThresholdPercent=90 \
  -XX:G1RSetUpdatingPauseTimePercent=5 \
  -XX:SurvivorRatio=32 \
  -XX:MaxTenuringThreshold=1 \
  -Dfml.readTimeout=120 \
  -Dsun.rmi.dgc.server.gcInterval=2147483646 \
  --add-opens java.base/java.util=ALL-UNNAMED \
  --add-opens java.base/java.lang=ALL-UNNAMED \
  -jar "$JAR" --nogui

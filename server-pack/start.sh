#!/usr/bin/env bash
set -euo pipefail

JAR="libraries/net/neoforged/minecraft-server-patched/26.1.2.130/minecraft-server-patched-26.1.2.130.jar"
INSTALLER="neoforge-26.1.2.130-installer.jar"
MEMORY="${1:-10G}"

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

# 3. Set JVM memory in user_jvm_args.txt
if [ ! -f "user_jvm_args.txt" ] || ! grep -q '^[[:space:]]*-Xmx' user_jvm_args.txt; then
  echo "-Xms${MEMORY}" > user_jvm_args.txt
  echo "-Xmx${MEMORY}" >> user_jvm_args.txt
fi

# 4. Start the server using NeoForge's run.sh (has proper classpath)
echo "Starting server with NeoForge 26.1.2.130..."
exec bash run.sh nogui

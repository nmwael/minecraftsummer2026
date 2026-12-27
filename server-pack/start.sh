#!/usr/bin/env bash
set -euo pipefail

JAR="neoforge-26.1.2.76.jar"
MEMORY="${1:-4G}"

if [ ! -f "$JAR" ]; then
  echo "Server jar not found. Run setup-server.sh first."
  exit 1
fi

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

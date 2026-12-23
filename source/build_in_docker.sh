#!/bin/bash
# tasmnx - builds tasmnx.nro with Docker. Run it from this repository, on WSL2 or Linux:
#
#   bash source/build_in_docker.sh
#
# Input (your own legally dumped game, never committed: .gitignore already skips it):
#   game/        the extracted Xbox 360 disc of The Amazing Spider-Man (Default.xex, Data/*.pkz, Video/ ...)
#
# Environment:
#   GAME_DIR       where the extracted disc is (default ./game)
#   JOBS           parallel jobs (default 4)
#   VOLUME         Docker volume that holds the build tree, /w inside the containers (default tasmnx-src)
#   BUILDER_IMAGE  host tools image with Clang >= 18 (default silkeh/clang:20)
#   SWITCH_IMAGE   image with devkitPro (default ghcr.io/autorunhq/switch-dev:latest)
#   PROFILE=0      build without the trained profile (slower game code)
#   RECODEGEN=1    generate the game code again even if it is already there
#
# Output: saida/tasmnx.nro and saida/logs/
#
# Two stages share the volume:
#   1. source/builder.sh  the base + the patch, the code generator, the shader tools, the game code from your
#                         Default.xex, the shaders from your Data/*.pkz
#   2. source/switch.sh   the devkitA64 build, up to tasmnx.nro
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
GAME_DIR=${GAME_DIR:-$ROOT/game}
JOBS=${JOBS:-4}
VOLUME=${VOLUME:-tasmnx-src}
BUILDER_IMAGE=${BUILDER_IMAGE:-silkeh/clang:20}
SWITCH_IMAGE=${SWITCH_IMAGE:-ghcr.io/autorunhq/switch-dev:latest}

command -v docker >/dev/null || { echo "docker not found: run this script on WSL2 or Linux with Docker"; exit 1; }
for f in tasmnx-switch.patch tasmnx-pgo-profile.tar.xz builder.sh switch.sh; do
  [ -f "$ROOT/source/$f" ] || { echo "missing source/$f"; exit 1; }
done
[ -n "$(find "$GAME_DIR" -maxdepth 1 -iname default.xex 2>/dev/null)" ] || {
  echo "missing Default.xex in $GAME_DIR (put your extracted disc in game/ or set GAME_DIR)"; exit 1; }
[ -d "$GAME_DIR/Data" ] || { echo "missing $GAME_DIR/Data (the extracted disc's packages)"; exit 1; }
GAME_DIR=$(cd "$GAME_DIR" && pwd)

mkdir -p "$ROOT/saida/logs"
case "$VOLUME" in /*) mkdir -p "$VOLUME" ;; *) docker volume create "$VOLUME" >/dev/null ;; esac
ARGS=(--rm -v "$VOLUME":/w -v "$ROOT":/host -v "$GAME_DIR":/game:ro
      -e JOBS="$JOBS" -e PROFILE="${PROFILE:-1}" -e RECODEGEN="${RECODEGEN:-}")

echo "=== stage 1: tools, game code and shaders ($BUILDER_IMAGE) ==="
docker run "${ARGS[@]}" "$BUILDER_IMAGE" bash /host/source/builder.sh

echo
echo "=== stage 2: the Switch build ($SWITCH_IMAGE) ==="
docker run "${ARGS[@]}" "$SWITCH_IMAGE" bash /host/source/switch.sh

echo
ls -la "$ROOT/saida/tasmnx.nro"

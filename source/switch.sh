#!/bin/bash
# tasmnx, stage 2. Runs inside ghcr.io/autorunhq/switch-dev, started by source/build_in_docker.sh after source/builder.sh.
# Builds app/out/switch/renut.nro with devkitA64 and copies it to saida/tasmnx.nro.
set -o pipefail

SRC=/w/tasmnx
HOST=${HOST:-/host}
BD=$SRC/app/out/switch
LOGS=$HOST/saida/logs
JOBS=${JOBS:-4}
mkdir -p "$LOGS"
export DEVKITPRO=/opt/devkitpro PYTHONDONTWRITEBYTECODE=1 PYTHONIOENCODING=utf8

for f in app/generated/.tasmnx_ready app/out/renut_switch/deko3d_glsl.bin app/out/renut_switch/shader_cache_switch.cpp \
         app/src/tasm_extra_functions.cpp out/deko3d_tools/spirv-cross-build/spirv-cross out/deko3d_tools/uam-build/uam; do
  [ -e "$SRC/$f" ] || { echo "missing $f: source/builder.sh has to finish first"; exit 1; }
done

PGO=use; [ "${PROFILE:-1}" = 0 ] && PGO=
cmake -S "$SRC/app" -B "$BD" -G Ninja -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_TOOLCHAIN_FILE="$SRC/tools/switch/cmake/switch-devkitA64.cmake" -DREXSDK_DIR="$SRC/sdk" \
  -DBANJO_PGO="$PGO" -DBANJO_SWITCH_LTO=ON -DBANJO_SWITCH_LTO_JOBS="$JOBS" \
  -DBANJO_DEKO3D_SPIRV_CROSS="$SRC/out/deko3d_tools/spirv-cross-build/spirv-cross" \
  -DBANJO_DEKO3D_UAM="$SRC/out/deko3d_tools/uam-build/uam" \
  -DBANJO_GLSLANG_VALIDATOR=/usr/bin/glslangValidator \
  -DPYTHON_EXECUTABLE=/usr/bin/python3 -DPython3_EXECUTABLE=/usr/bin/python3 > "$LOGS/switch_cfg.log" 2>&1
rc=$?; echo "configure rc=$rc"; [ $rc -eq 0 ] || { tail -20 "$LOGS/switch_cfg.log"; exit $rc; }

# The game code was generated in stage 1 and must not be generated again here: the passes over it would be lost.
if ninja -C "$BD" -n 2>/dev/null | grep -qiE 'codegen renut|Generating recompiled'; then
  echo "the build wants to generate the game code again: run source/build_in_docker.sh with RECODEGEN=1"; exit 1
fi

cmake --build "$BD" -j "$JOBS" > "$LOGS/switch_build.log" 2>&1
rc=$?; echo "build rc=$rc"
grep -E "error:|undefined reference" "$LOGS/switch_build.log" | sort | uniq -c | sort -rn | head -30
[ $rc -eq 0 ] || { tail -15 "$LOGS/switch_build.log"; exit $rc; }

[ -f "$BD/renut.nro" ] || { echo "renut.nro was not produced"; exit 1; }
cp -f "$BD/renut.nro" "$HOST/saida/tasmnx.nro"
sha256sum "$HOST/saida/tasmnx.nro"
echo "SWITCH_OK"

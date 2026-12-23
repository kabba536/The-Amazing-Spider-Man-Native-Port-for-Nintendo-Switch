#!/bin/bash
# tasmnx, stage 1. Runs inside the Clang image (silkeh/clang:20), started by source/build_in_docker.sh.
#   /w = Docker volume with the build tree   /host = this repository   /game = your extracted disc (read only)
# The tree has to be at /w/tasmnx: GCC finds a function in the trained profile by its source's path too.
#   STEPS="source tools code shaders" (default: all of them, in this order)
set -euo pipefail

SRC=/w/tasmnx
TOOLS=/w/tools
SHADERS=/w/shaders
HOST=${HOST:-/host}
GAME=${GAME:-/game}
JOBS=${JOBS:-4}
STEPS=${STEPS:-source tools code shaders}
LOGS=$HOST/saida/logs
BASE_URL=${BASE_URL:-https://github.com/ChanseyIsTheBest/renut_nx_ultimate_base.git}
BASE_COMMIT=f4ee8fea0aa1c6d7e7c41fb24e23538a18c8b05f
SPIRV_CROSS_URL=https://github.com/KhronosGroup/SPIRV-Cross.git
SPIRV_CROSS_COMMIT=b8bd9d53398efe5207b6eff552444453c53149f8
DXC_URL=${DXC_URL:-https://github.com/microsoft/DirectXShaderCompiler/releases/download/v1.8.2505.1/linux_dxc_2025_07_14.x86_64.tar.gz}
XEX_SHA256=7b10cddd19ea8ceb923581dddc9642bbf1c3c76301d34144d61851dc8ab4edf2
RG=$SRC/sdk/out/linux-amd64/Release/rexglue

export CC=clang CXX=clang++ PYTHONDONTWRITEBYTECODE=1 PYTHONIOENCODING=utf8 GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=safe.directory GIT_CONFIG_VALUE_0='*'
mkdir -p "$LOGS" "$TOOLS"
step() { echo; echo "=================== $* ==================="; }
# run <log> <command...>: the output goes to saida/logs/<log>.log; on failure its end is shown
run() { local log=$LOGS/$1.log; shift; "$@" > "$log" 2>&1 || { echo "FAILED: $* (see $log)"; tail -25 "$log"; exit 1; }; }

packages() {
  local missing=; for c in git curl make ninja xz pkg-config; do command -v $c >/dev/null || missing=1; done
  python3 -c 'import numpy, xxhash' 2>/dev/null || missing=1
  if [ -n "$missing" ] && [ -z "${SKIP_PACKAGES:-}" ]; then
    export DEBIAN_FRONTEND=noninteractive
    run apt_update apt-get update -qq
    run apt_install apt-get install -y -qq --no-install-recommends git curl ca-certificates make ninja-build pkg-config \
      libx11-xcb-dev libwayland-dev xz-utils python3-numpy python3-xxhash
  fi
  clang++ --version | head -1; cmake --version | head -1; python3 --version
}

source_tree() {
  step "source: the public base $BASE_COMMIT + source/tasmnx-switch.patch"
  if [ ! -f "$SRC/.tasmnx_patched" ]; then
    mkdir -p "$SRC"
    git -C "$SRC" init -q
    git -C "$SRC" config core.autocrlf false
    git -C "$SRC" fetch -q --depth 1 "$BASE_URL" "$BASE_COMMIT" || { echo "could not fetch $BASE_URL"; exit 1; }
    git -C "$SRC" checkout -q -f FETCH_HEAD
    git -C "$SRC" apply --whitespace=nowarn "$HOST/source/tasmnx-switch.patch" || { echo "the patch did not apply"; exit 1; }
    # The base carries another game's trained profile; this port has its own.
    rm -rf "$SRC/pgo-inplace" "$SRC/pgo"
    mkdir -p "$SRC/pgo"
    tar -xJf "$HOST/source/tasmnx-pgo-profile.tar.xz" -C "$SRC"
    touch "$SRC/.tasmnx_patched"
  fi
  local xex; xex=$(find "$GAME" -maxdepth 1 -type f -iname default.xex | head -1)
  [ -n "$xex" ] || { echo "missing Default.xex"; exit 1; }
  local got; got=$(sha256sum "$xex" | cut -d' ' -f1)
  echo "Default.xex sha256 $got"
  [ "$got" = "$XEX_SHA256" ] || { echo "this Default.xex is not the supported one (expected $XEX_SHA256)"; exit 1; }
  mkdir -p "$SRC/app/assets" "$SRC/out"
  cmp -s "$xex" "$SRC/app/assets/Default.xex" || cp -f "$xex" "$SRC/app/assets/Default.xex"
}

build_tool() {  # build_tool <name> <source folder> <target> [cmake options]
  local name=$1 from=$2 target=$3; shift 3
  run "${name}_cfg" cmake -S "$from" -B "$TOOLS/$name" -G Ninja -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ "$@"
  run "${name}_build" ninja -C "$TOOLS/$name" -j "$JOBS" "$target"
}

tools() {
  step "tools: DXC, the code generator, XenosRecomp, SPIRV-Cross, uam"
  local dxc=$SRC/app/thirdparty/reblue-XenosRecomp/thirdparty/dxc-bin
  if [ ! -x "$dxc/bin/x64/dxc-linux" ] || [ ! -f "$dxc/lib/x64/libdxcompiler.so" ]; then
    rm -rf "$TOOLS/dxc"; mkdir -p "$TOOLS/dxc" "$dxc/bin/x64" "$dxc/lib/x64"
    curl -fsSL -o "$TOOLS/dxc.tar.gz" "$DXC_URL" || { echo "DXC download failed: $DXC_URL"; exit 1; }
    tar -xzf "$TOOLS/dxc.tar.gz" -C "$TOOLS/dxc"
    cp -f "$(find "$TOOLS/dxc" -type f -name dxc | head -1)" "$dxc/bin/x64/dxc-linux"
    cp -f "$(find "$TOOLS/dxc" -type f -name 'libdxcompiler.so*' | head -1)" "$dxc/lib/x64/libdxcompiler.so"
    chmod +x "$dxc/bin/x64/dxc-linux"
  fi
  if [ ! -x "$RG" ]; then
    cd "$SRC/sdk"
    run rexglue_cfg cmake --preset linux-amd64 -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DREXGLUE_BUILD_TESTS=OFF
    run rexglue_build cmake --build out/build/linux-amd64 --config Release --target rexglue -j "$JOBS"
    [ -x "$RG" ] || { echo "rexglue was not built"; exit 1; }
  fi
  local bin=$SRC/out/host_tools dk=$SRC/out/deko3d_tools
  mkdir -p "$bin" "$dk/spirv-cross-build" "$dk/uam-build"
  if [ ! -x "$bin/XenosRecomp" ]; then
    rm -rf "$TOOLS/xr-src"; cp -r "$SRC/app/thirdparty/reblue-XenosRecomp" "$TOOLS/xr-src"
    build_tool xenosrecomp "$TOOLS/xr-src" XenosRecomp -DXENOS_RECOMP_RENUT=ON -DXENOS_RECOMP_DXIL=OFF
    cp -f "$dxc/lib/x64/libdxcompiler.so" "$bin/"
    cp -f "$TOOLS/xenosrecomp/XenosRecomp/XenosRecomp" "$bin/"
  fi
  if [ ! -x "$dk/spirv-cross-build/spirv-cross" ]; then
    rm -rf "$TOOLS/sc-src"; git init -q "$TOOLS/sc-src"
    git -C "$TOOLS/sc-src" fetch -q --depth 1 "$SPIRV_CROSS_URL" "$SPIRV_CROSS_COMMIT"
    git -C "$TOOLS/sc-src" checkout -q FETCH_HEAD
    build_tool spirvcross "$TOOLS/sc-src" spirv-cross -DSPIRV_CROSS_ENABLE_TESTS=OFF -DSPIRV_CROSS_SHARED=OFF \
      -DSPIRV_CROSS_ENABLE_C_API=OFF
    cp -f "$TOOLS/spirvcross/spirv-cross" "$dk/spirv-cross-build/"
  fi
  if [ ! -x "$dk/uam-build/uam" ]; then
    rm -rf "$TOOLS/uam-src"; cp -r "$SRC/app/thirdparty/uam" "$TOOLS/uam-src"
    build_tool uam "$TOOLS/uam-src" uam_tool
    cp -f "$TOOLS/uam/uam" "$dk/uam-build/"
  fi
  if [ ! -x "$bin/zstd" ]; then
    rm -rf "$TOOLS/zstd"; cp -r "$SRC/app/thirdparty/reblue-XenosRecomp/thirdparty/zstd" "$TOOLS/zstd"
    run zstd_build make -C "$TOOLS/zstd/programs" -j "$JOBS" CC=clang zstd
    cp -f "$TOOLS/zstd/programs/zstd" "$bin/"
  fi
  ls "$bin" "$dk"/*/
}

code() {
  step "code: your Default.xex -> app/generated"
  local gen=$SRC/app/generated
  if [ -f "$gen/.tasmnx_ready" ] && [ -z "${RECODEGEN:-}" ]; then
    echo "already generated (RECODEGEN=1 generates it again)"; return
  fi
  cd "$SRC/app"; rm -rf generated
  run codegen env REXSDK_DIR="$SRC/sdk" REXGLUE_DUMP_IMAGE="$SRC/out/renut_image.bin" "$RG" -f codegen renut_manifest.toml
  echo "generated files: $(ls generated | wc -l), unresolved: $(grep -c Unresolved "$LOGS/codegen.log" || true)"
  cd "$SRC"
  # Functions whose address only the game's data holds: written from your executable too.
  run extra_functions python3 tools/tasm_extra_functions.py --rexglue "$RG"; tail -1 "$LOGS/extra_functions.log"
  echo "the optimisation passes over the game code (the longest step)"
  run post_codegen python3 tools/post_codegen.py
  # What this game needs after them, always in this order.
  cat >> "$gen/renut_pch.h" <<'P'

// tasmnx (tools/tasm_pgo_marks.py): ends a block where a dropped register save / restore call was; no instruction.
#ifndef REX_PGO_CALL_MARK
#define REX_PGO_CALL_MARK() __asm__ __volatile__("")
#endif
P
  run pgo_marks python3 tools/tasm_pgo_marks.py --gen app/generated; tail -1 "$LOGS/pgo_marks.log"
  run shadow_calls python3 tools/tasm_shadow_calls.py --gen app/generated; cat "$LOGS/shadow_calls.log"
  run lock_fences python3 tools/tasm_lock_fences.py --gen app/generated; tail -3 "$LOGS/lock_fences.log"
  touch "$gen/.tasmnx_ready"
}

shaders() {
  step "shaders: Default.xex and Data/*.pkz -> the deko3d package"
  cd "$SRC"
  if [ -f app/out/renut_switch/.tasmnx_ready ]; then echo "already translated"; return; fi
  [ -f out/renut_image.bin ] || { echo "out/renut_image.bin is missing: the code step writes it"; exit 1; }
  local t=$SRC/out/host_tools common=app/thirdparty/reblue-XenosRecomp/XenosRecomp/shader_common.h
  export LD_LIBRARY_PATH=$t PATH=$t:$PATH
  rm -rf out/shader_dump "$SHADERS"; mkdir -p "$SHADERS/early_alpha_hlsl" "$SHADERS/spirv" app/out/pc/renut_gpu
  run shaders_dump python3 tools/tasm_package_shaders.py --game "$GAME/Data" --image out/renut_image.bin --out out/shader_dump --jobs "$JOBS"
  tail -1 "$LOGS/shaders_dump.log" | cut -c1-80
  run shaders_pass1 env BANJO_HLSL_DUMP_ONLY=1 "$t/XenosRecomp" out/shader_dump "$SHADERS/early_alpha_pass1.cpp" "$common" "$SHADERS/early_alpha_hlsl"
  run early_alpha python3 tools/renut_early_alpha.py "$SHADERS/early_alpha_hlsl" --jobs "$JOBS"; tail -1 "$LOGS/early_alpha.log"
  run shaders_pass2 env BANJO_SKIP_PC_SPIRV=1 BANJO_HLSL_OVERRIDE="$SHADERS/early_alpha_hlsl" BANJO_DEKO3D_SPIRV_DIR="$SHADERS/spirv" \
    "$t/XenosRecomp" out/shader_dump "$SHADERS/shader_cache_deko3d.cpp" "$common"
  echo "SPIR-V files: $(ls "$SHADERS/spirv" | wc -l)"
  cp -f "$SHADERS/shader_cache_deko3d.cpp" app/out/pc/renut_gpu/shader_cache.cpp
  run shaders_deko3d python3 tools/deko3d_shaders.py --spirv "$SHADERS/spirv" --out "$SHADERS" --jobs "$JOBS"; tail -2 "$LOGS/shaders_deko3d.log"
  run shaders_opt python3 tools/deko3d_glsl_opt.py --in "$SHADERS/glsl" --out "$SHADERS/glsl_opt"
  run shaders_pkg python3 tools/deko3d_shader_package.py --glsl "$SHADERS/glsl_opt" --out app/out/renut_switch; tail -1 "$LOGS/shaders_pkg.log"
  run shaders_cache python3 tools/renut_switch_shader_cache.py --pc app/out/pc; tail -1 "$LOGS/shaders_cache.log"
  touch app/out/renut_switch/.tasmnx_ready
}

packages
for s in $STEPS; do
  case $s in source) source_tree ;; tools) tools ;; code) code ;; shaders) shaders ;; *) echo "unknown step $s"; exit 1 ;; esac
done
echo; echo "BUILDER_OK"

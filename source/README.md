# Building tasmnx from source

This folder holds the source code of the port and everything needed to build `tasmnx.nro`. The code is a patch that turns the public [renut_nx_ultimate_base](https://github.com/ChanseyIsTheBest/renut_nx_ultimate_base) tree into the port of *The Amazing Spider-Man*.

**No game files, game code or game data are distributed here.** The game's code, its shaders and a few helper functions are generated on your PC from your own legally dumped copy. The build never uploads or commits them.

## Files

| File | Purpose |
|---|---|
| `tasmnx-switch.patch` | The port, against `renut_nx_ultimate_base` commit `f4ee8fea0aa1c6d7e7c41fb24e23538a18c8b05f` |
| `tasmnx-pgo-profile.tar.xz` | The profile the game code is optimized with: how often each branch ran while playing on a console. Counts only, no game code or data |
| `build_in_docker.sh` | Runs the whole build with Docker |
| `builder.sh` | Stage 1: source tree, tools, game code and shaders |
| `switch.sh` | Stage 2: the devkitA64 build, up to `tasmnx.nro` |

### What to look at in the patch

| Path | What it does |
|---|---|
| `app/src/renut_engine/gpu/backend/tasm_far_shadows.cpp`, `app/src/tasm_shadow_layers.cpp` | The two farthest shadow layers are kept for a few frames and moved with the camera |
| `app/src/tasm_wwise_native.cpp` | The game's reverb as native code, with bit-identical results |
| `app/src/tasm_wwise_tail.cpp` | Sounds that never ended kept New Game on its loading screen |
| `app/src/tasm_occlusion.cpp` | Answers the lamps' visibility queries the game waits for |
| `app/src/tasm_boot_splash.cpp` | The boot screens |
| `app/src/game_menu.cpp` | The in-game menu's options for this game |
| `app/src/renut_engine/gpu/` | Adaptation of the renderer: Direct3D offsets, normal maps, lights, SMAA on a 10-bit image, index buffers |
| `app/thirdparty/reblue-XenosRecomp/`, `app/thirdparty/plume/` | Changes to the shader translator and the deko3d layer |
| `sdk/src/` | Changes to the runtime's Switch layer: memory, threads and their priorities |
| `app/config/`, `app/*.toml`, `app/src/cpu/hot/` | Function boundaries, code generation options, lists of the hottest functions |
| `tools/tasm_*` | Shader extraction from the `.pkz` packages and the passes this game needs after code generation |
| `tools/pgo_*` | Tools that check the profile and move it to changed code |

## Requirements

- An x86-64 PC with Docker, on Linux or on Windows with **WSL2**.
- About 25 GB of free disk space and at least 12 GB of memory.
- Internet access for the first run. It downloads two public Docker images (`silkeh/clang:20` and `ghcr.io/autorunhq/switch-dev:latest`), a few Debian packages, the base, SPIRV-Cross and Microsoft's DXC, all at fixed versions except the images.
- Your own extracted copy of *The Amazing Spider-Man* for Xbox 360, title ID `415608B5`, without a title update.

`Default.xex` must have this SHA-256. The build stops if it does not:

```text
7b10cddd19ea8ceb923581dddc9642bbf1c3c76301d34144d61851dc8ab4edf2
```

## Build

1. Put your extracted disc in a folder named `game` at the root of this repository. Git ignores it.

   ```text
   game/
     Default.xex
     Data/        the .pkz packages
     Video/
     nxeart
   ```

2. From the root of the repository, run:

   ```bash
   bash source/build_in_docker.sh
   ```

3. The result is `saida/tasmnx.nro`. The logs of every step are in `saida/logs/`.

The first build can take a few hours. Later runs reuse the Docker volume `tasmnx-src` and only do what changed.

Status of these scripts: the patch, the tools and the translation of the game code were run from a clean base. The
optimisation passes, the shaders and the Switch stage have not been run from start to finish through these scripts yet.
If a step fails, please open an issue with its log.

| Variable | Default | Meaning |
|---|---|---|
| `GAME_DIR` | `./game` | Where your extracted disc is |
| `JOBS` | `4` | Parallel jobs. More jobs need more memory |
| `VOLUME` | `tasmnx-src` | Docker volume, or the full path of a folder, for the build tree |
| `PROFILE` | `1` | `0` builds without the profile. The game runs slower |
| `RECODEGEN` | empty | `1` generates the game code again |

Use a new `VOLUME` when the patch changes: it is applied to a clean base only.

## What the build does

**Stage 1, `builder.sh`**

1. **`source`**: fetches the base at the commit above, applies the patch, puts the profile in place and checks your `Default.xex`.
2. **`tools`**: builds the code generator (`rexglue`), the shader translator (XenosRecomp), SPIRV-Cross, uam and zstd, and downloads DXC. DXC is a build tool only and does not go into the NRO.
3. **`code`**: translates `Default.xex` into C++ in `app/generated`, writes the functions whose address only the game's data holds (`tools/tasm_extra_functions.py`), runs the base's optimisation passes and then this game's own.
4. **`shaders`**: takes the shaders out of `Default.xex` and `Data/*.pkz`, translates them to deko3d shaders and packs them.

**Stage 2, `switch.sh`**

Compiles everything with devkitA64, with link-time optimisation and the profile, and writes `tasmnx.nro`.

## Installing your build

```text
sdmc:/switch/tasmnx/tasmnx.nro      saida/tasmnx.nro
sdmc:/switch/tasmnx/game_root/      your extracted disc
```

Start it from the Homebrew Menu in title mode. The port writes its settings file, `tasmnx.toml`, by itself.

## Notes

- The icon in the patch is the project's own logo. To use another one, replace `tools/switch/icon/tasmnx_icon.jpg` (256×256) before stage 2.
- Work on the port continues. Expect rough edges, and please say which commit you built when you report a problem.
- Building does not give you the game: the NRO does nothing without your own copy on the SD card.

## Licence

GNU General Public License v3: see [LICENSE](../LICENSE) and the additional terms in [AUTHORSHIP.md](../AUTHORSHIP.md). The files the patch changes keep their own authors and licences, listed in [CREDITS.md](../CREDITS.md).

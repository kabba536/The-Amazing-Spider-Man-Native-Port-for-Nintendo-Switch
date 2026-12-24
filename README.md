<p align="center">
  <img src="images/banner.jpg" alt="The Amazing Spider-Man, native port for Nintendo Switch, by Kabba" width="100%">
</p>

<h1 align="center">The Amazing Spider-Man Native Port for Nintendo Switch</h1>

<p align="center">
  <b>Port by Kabba (<a href="https://github.com/kabba536">@kabba536</a>)</b> · <a href="README_PT.md">Ler em português</a>
</p>

<p align="center">
  <a href="#requirements"><img src="https://img.shields.io/badge/platform-Nintendo_Switch-e60012?style=for-the-badge" alt="Platform: Nintendo Switch"></a>
  <a href="https://github.com/kabba536/The-Amazing-Spider-Man-Native-Port-for-Nintendo-Switch/releases/latest"><img src="https://img.shields.io/badge/download-v0.1.0-2ea44f?style=for-the-badge" alt="Download v0.1.0"></a>
  <a href="source/README.md"><img src="https://img.shields.io/badge/source-available-2ea44f?style=for-the-badge" alt="Source: available"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0-1f6feb?style=for-the-badge" alt="License: GPL-3.0"></a>
</p>

<p align="center">
  <a href="https://github.com/kabba536/The-Amazing-Spider-Man-Native-Port-for-Nintendo-Switch/releases/latest"><b>Download</b></a> ·
  <a href="#installation">Installation</a> ·
  <a href="#screenshots">Screenshots</a> ·
  <a href="#performance">Performance</a> ·
  <a href="#how-it-works">How it works</a> ·
  <a href="#build-it-from-source">Build it</a> ·
  <a href="#development-roadmap">Roadmap</a> ·
  <a href="#support-the-project">Support</a> ·
  <a href="#credits">Credits</a>
</p>

---

**tasmnx** is a native port of *The Amazing Spider-Man* for Nintendo Switch, based on the static recompilation of the original Xbox 360 executable.

Swing through Manhattan directly on Nintendo Switch hardware, with a native rendering pipeline, corrected graphics, a custom in-game settings menu and no need to overclock.

No game files are included. You must provide your own legitimate copy of *The Amazing Spider-Man* for Xbox 360.

> [!IMPORTANT]
> **tasmnx v0.1.0, the first public release, is available: [download it here](https://github.com/kabba536/The-Amazing-Spider-Man-Native-Port-for-Nintendo-Switch/releases/latest).**
>
> - **Playable on a real console.** The menus, the videos, the first chapters of the story and the open world of Manhattan all run on a Nintendo Switch. The full story has not been played from start to finish yet.
> - **Open world at about 24 FPS on average** in handheld mode. The target is a stable 30 FPS without overclocking, and work on it continues.
> - **54,458 shader variants compiled ahead of time**, so the console has far fewer to build while you play.
> - **Custom in-game menu** opened with **L + R + D-PAD UP**.
> - **Source code available** in [`source/`](source/README.md), under the GPL-3.0.
>
> No game files are included: you need your own copy of the game. Download the port only from this page. Anyone offering it elsewhere is not doing so on my behalf.

https://github.com/user-attachments/assets/56c2b94d-313b-4348-a74c-7dd34d51d1dd

<img src="images/swing_clip.webp" alt="Swinging from the streets to the rooftops of Manhattan, recorded on a Nintendo Switch in handheld mode" width="100%">

<p align="center"><i>Recorded on a Nintendo Switch in handheld mode, development build b14.</i></p>

## Screenshots

All pictures were captured on a Nintendo Switch, from development builds made between 21 and 23 December 2026.

![Spider-Man above Manhattan and Central Park, running on a Nintendo Switch](images/manhattan.jpg)

| | |
|---|---|
| ![Swinging above the city](images/swing.jpg) | ![Leaping between buildings](images/leap.jpg) |
| ![Web-swinging over a park](images/park.jpg) | ![Reaching a helicopter](images/helicopter.jpg) |
| ![Inside the Oscorp laboratories](images/oscorp.jpg) | ![Visiting Dr. Connors](images/cell.jpg) |

The bar at the top of some pictures is a system monitor. It shows the frame rate and the console's clock speeds at that moment.

## Status

| Area | State |
|---|---|
| Boot, menus and videos | **Working** |
| First chapters of the story, indoor areas | **Playable**, being tested |
| Open world (Manhattan) | **Playable**, about 24 FPS on average in handheld mode |
| Docked mode | **Playable**, about 20 FPS in the open world, being optimized |
| Audio | **Working**; the cuts heard in heavy areas did not return in the latest console test |
| Complete story, from start to finish | Not tested yet |
| Public release | **[v0.1.0](https://github.com/kabba536/The-Amazing-Spider-Man-Native-Port-for-Nintendo-Switch/releases/latest)** |

## Performance

Measured on a real Nintendo Switch with development build b14, from the logs the port writes every 10 seconds.

| Scene | Mode | 3D resolution | Average | Slowest 10% |
|---|---|---|---:|---:|
| Open world | Handheld | 432 lines | **24 FPS** | 22 FPS |
| Lighter scenes, same session | Handheld | 432 lines | **29–30 FPS** | 27 FPS |
| Open world | Docked | 720 lines and above | **20 FPS** | 16–18 FPS |

"Slowest 10%" is the frame rate below which the slowest tenth of the 10-second measurements fell. A recording of the handheld session shows the CPU at 1020 MHz and the GPU at 460.8 MHz. Clock speeds were changed at times during the docked session, so take that row as a rough figure. Results vary with the location, the traffic and the speed of the swing.

- **30 FPS is the target by design.** The Xbox 360 game runs at 30 FPS in play, and so does the port.
- **Resolution.** The Xbox 360 game draws its 3D image at 1120×632. The current handheld default is 456 lines, upscaled to the screen with FSR. Text and HUD stay sharp.
- **What limits it.** In handheld mode it is mainly the processor: the open world sends close to 4,000 draw calls a frame, about 1,500 of them for shadows. In docked mode it is the GPU.

### How the open world has improved

| Build | Date | Main change | Open world, handheld |
|---|---|---|---:|
| b8 | 21 December | First full set of shaders compiled ahead of time | 11–15 FPS |
| b9 | 21 December | The system's 460.8 MHz GPU profile in handheld mode, more shaders | 14–20 FPS |
| b13 | 22 December | Code optimized with a profile recorded in the open world | about 21 FPS |
| b14 | 22 December | Distant shadows redrawn less often, better thread order | about 24 FPS |
| b15 | 23 December | Memory fetched earlier, fixes for shadows, loading and docked mode | Runs well on the console, not measured yet |

These are separate play sessions, not a controlled benchmark. The b14 figure was measured at 432 lines and the b13 one at 456.

### Overclocking

Overclocking is optional, and the goal is not to need it.

In handheld mode tasmnx only selects one of the system's own GPU profiles, 460.8 MHz. It can be turned off, and the port never raises the processor's clock.

In one test of an earlier build (b11) with the CPU raised to 1581 MHz, the open world ran at about 25–29 FPS. That is one test on one console, not a recommended setting.

## Graphics and visual fixes

The aim is to look like the Xbox 360 game. These problems were found and fixed during development.

### Lighting and colour

- **Nearly black interiors.** The direction of each surface was being read at the wrong scale, and the game's lights left invalid values behind. Both were corrected.
- **Wrong brightness.** The game's own display gamma curve is now applied.
- **Faces and coats split into two tones.** The game's normal maps have a signed channel that was not being read as signed. They are now converted correctly.

### Shadows

- The open world's shadows are drawn in four layers, from near to far. The two nearest are drawn every frame. The two farthest are kept for a few frames and moved with the camera, which saves about 20% of a frame's draw calls.
- **Dark strip at the bottom of the screen while swinging.** Found and fixed in b15.
- Shadow quality can be set to High (as on the Xbox 360), Medium, Low or Off.

### Image stability

- **Flickering picture.** The game reuses its index buffers right after a draw call, and the renderer was reading them too late. Fixed in b13.
- **Edge smoothing (SMAA)** now works with the game's 10-bit image, in handheld and docked mode.
- **Upscaling** with FSR, and dynamic resolution in docked mode.

## CPU, audio and stability

- Native ARM64 code, with no emulation of the Xbox 360 processor.
- Profile-guided optimization, trained with real play sessions on the console.
- Work spread over all four processor cores, with part of the audio moved to the fourth.
- A hand-optimized version of one of the game's most expensive audio effects.
- **Audio cuts in the open world.** The sound thread was being served too late. Its priority and its buffer were corrected in b14.
- **Crash when entering the open world in docked mode.** The console was running out of memory. Fixed in b7.
- **Freeze on the loading screen.** A timing fault in the game's own loading code could leave it waiting forever, in about 1 of every 30 starts of the PC test version. Fixed in b15. It was never seen on the console.

## tasmnx custom menu

Open the in-game menu at any time by pressing:

**L + R + D-PAD UP**

It includes:

- Language
- Frame rate limit
- Internal resolution, for handheld and docked mode
- Dynamic resolution, for handheld and docked mode
- Shadow quality (High / Medium / Low / Off)
- Anti-aliasing (Off / SMAA / FXAA), for handheld and docked mode
- Upscale filter (Nearest / Bilinear / FSR Full / FSR Lite)
- Brightness
- Rumble
- Button layout and controller mapping
- Show FPS
- Achievements list

The game can be played in English, French, German, Italian or Spanish, and the menu follows the game's language.

## Boot screen

The port opens with its own boot sequence: the two project logos, then the legal notice. It can be turned off in the configuration file.

## How it works

tasmnx is not an emulator.

```mermaid
flowchart LR
    A["Your own Xbox 360 disc"] --> B["Default.xex<br>PowerPC code"]
    A --> C["Data packages<br>13,183 shader containers"]
    B -->|"ReXGlue"| D["Native ARM64 code"]
    C -->|"XenosRecomp + uam"| E["Native Switch shaders"]
    D --> F(["tasmnx.nro"])
    E --> F
    G["reNut renderer<br>on deko3d"] --> F
```

1. **The game's code.** The original Xbox 360 PowerPC executable is translated ahead of time into native ARM64 code, with a modified ReXGlue runtime.
2. **The graphics.** The game's Direct3D calls are intercepted and drawn by the reNut renderer on deko3d, which uses the console's GPU directly.
3. **The shaders.** 13,183 shader containers are read from the game's own files, translated and compiled ahead of time.
4. **The rest.** Input, audio, video playback and saves run on a native runtime instead of an emulated system.

The goal is to preserve the original game while making the best use of the Nintendo Switch's hardware.

## Requirements

- A Nintendo Switch running custom firmware, such as Atmosphère.
- Your own legitimate copy of *The Amazing Spider-Man* for Xbox 360 (title ID `415608B5`).
- Approximately 9 GB of free space on the SD card.
- Homebrew Menu running in title mode. Applet mode (through the Album) does not provide enough memory.

Overclocking is not required.

## Installation

1. Download `tasmnx_0.1.0.zip` from the [latest release](https://github.com/kabba536/The-Amazing-Spider-Man-Native-Port-for-Nintendo-Switch/releases/latest) and extract it to the root of the SD card. The port goes to:

   ```text
   sdmc:/switch/tasmnx/
   ```

2. Extract your own game disc and copy its files to:

   ```text
   sdmc:/switch/tasmnx/game_root/
   ```

   This folder must contain `Default.xex`, `nxeart`, `Data/` and `Video/`.

3. Open any installed game while holding **R** to enter the Homebrew Menu in title mode, then select **The Amazing Spider-Man**. Do not start it from the Album.

Keep `deko3d_shaders.bin` and `deko3d_shaders.bin.idx` next to `tasmnx.nro`. They are the shaders compiled ahead of time: without them the game stutters while the console compiles them.

Please do not ask for game files. This project does not provide them and never will.

## Build it from source

The port's source code is in [`source/`](source/README.md): a patch against its public base, renut_nx_ultimate_base, and the scripts that build everything with Docker.

```bash
bash source/build_in_docker.sh
```

You need your own extracted copy of the game: its code and shaders are translated on your PC, from your files. There is no game code and no game data in this repository. The requirements and every step are in [source/README.md](source/README.md).

## Known limitations

- The open world is still below the 30 FPS target, and docked mode is slower there than handheld mode.
- Lamps are drawn without their lens flare.
- The first visit to a new area may stutter if one of its shaders was not compiled ahead of time.
- The full story has not been played from start to finish on the console yet.
- Only the Xbox 360 version with title ID `415608B5` is supported.

## Development roadmap

- [x] Boot, menus and videos on a real console
- [x] First chapters of the story
- [x] Open world of Manhattan
- [x] Corrected lighting, brightness and normal maps
- [x] Custom in-game menu
- [x] Edge smoothing in handheld and docked mode
- [x] Source code published
- [x] First public release (v0.1.0)
- [ ] Stable 30 FPS in the open world, handheld, without overclocking
- [ ] Better performance in docked mode
- [ ] Lens flares on the lamps
- [ ] Complete story tested from start to finish

## Another port of this game

[re_tasm-nx](https://github.com/daitama/re_tasm-nx) by daitama is a different Switch port of the same game, and it was released first, on 22 December 2026. The two are separate projects that start from the same public base, renut_nx_ultimate_base (GPL-3.0). Mine began on 20 December 2026 and uses none of re_tasm-nx's code: see [AUTHORSHIP.md](AUTHORSHIP.md).

## Questions and feedback

Open a GitHub issue and say which version you use, whether you play docked or handheld, and where in the game it happened. `LEIA-ME.txt`, in the package, explains how to turn the logs on. Please do not report problems with builds obtained elsewhere: they do not come from this project.

Do not upload game files, disc images or personal data.

## Support the project

tasmnx is a free, non-commercial community project.

If you appreciate the work and would like to support continued development, you can contribute through PayPal:

**[Support tasmnx through PayPal](https://www.paypal.com/pt/digital-wallet/send-receive-money/send-money)**

Recipient: `kabbapaypal@gmail.com`

Donations are optional and do not purchase access, features or release dates. See [SUPPORT.md](SUPPORT.md) for more information.

## Credits

**Kabba536**: tasmnx development, Nintendo Switch port, adaptation of the renderer to this game, visual fixes, performance work, in-game menu options for this game and project maintenance.

This port builds on the work of:

- **ChanseyIsTheBest**: renut_nx_ultimate_base, the base this port started from.
- **reNut** and **masterspike52**: the [reNut](https://github.com/masterspike52/reNut) Direct3D renderer.
- **Tom Clay**: [ReXGlue](https://github.com/rexglue/rexglue-sdk), derived from **Xenia** (Ben Vanik and contributors).
- **StevensND**: [nfsmw-nx](https://github.com/StevensND/nfsmw-nx), the SDK's Nintendo Switch layer.
- **hedge-dev**: [XenosRecomp](https://github.com/hedge-dev/XenosRecomp), shader translation.
- **ibuhs**: [AmazingSpidermaniOS](https://github.com/ibuhs/AmazingSpidermaniOS), public notes about how this game behaves.
- **fincs**: deko3d and uam.
- **devkitPro** and **switchbrew**: libnx and the homebrew development tools.

The complete list, with each project's licence, is in [CREDITS.md](CREDITS.md).

## Authorship and source code

The port's code is under the GNU General Public License v3 (GPL-3.0), like the base it is built on. The full text is in [LICENSE](LICENSE) and the code is in [`source/`](source/README.md).

Please read [AUTHORSHIP.md](AUTHORSHIP.md) before reusing anything from this page or from the port.

## Disclaimer

*The Amazing Spider-Man* and all related names, characters, logos and trademarks, and the game shown in the screenshots, belong to their respective owners (Activision, Marvel, Columbia Pictures). Nintendo Switch is a trademark of Nintendo and Xbox 360 is a trademark of Microsoft.

This is an independent, unofficial and non-commercial fan project. It is not affiliated with, sponsored by or endorsed by Activision, Beenox, Marvel, Sony Pictures, Nintendo or Microsoft.

Users must provide their own legitimate copy of *The Amazing Spider-Man*.

---

**The Amazing Spider-Man on Nintendo Switch.**

**Welcome to Manhattan.**

The project continues.

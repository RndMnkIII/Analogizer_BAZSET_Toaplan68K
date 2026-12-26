# Toaplan 68k Multicore for Analogue Pocket, with Analogizer support

openFPGA core **RndMnkIII.Toaplan68K_Analogizer**: the Toaplan 68000 multicore with support for the Analogizer adapter by @RndMnkIII (analog video to CRT TVs and monitors, and SNAC controllers).

> **The core is not mine.** The arcade core is by **RodimusFVC** ([Arcade-Toaplan68K_MiSTer](https://github.com/RodimusFVC/Arcade-Toaplan68K_MiSTer)) and the Analogue Pocket port and ROM Builder are by **BAZSET** ([original Pocket core](https://github.com/bazset/OpenFPGA_BAZSET/tree/main/Toaplan68K)). This repository adds Analogizer support to it. Supported games, controls and known limits are described on the original core page.

## Changes from the original core
* Analog video on the Analogizer at the board's own refresh rate: RGBS, RGsB, YPbPr, Y/C (NTSC/PAL) and SVGA scandoubler.
* **90° rotation (CW or CCW)** of the analog output, in 480i, 480p (YPbPr) or SVGA 640x480.
* SNAC controllers for players 1 and 2: DB15, NES, SNES, PSX and N64.
* "Blank Pocket screen" option of `analogizer.bin`.
* The SNAC controller and the player assignment come from `analogizer.bin` (Analogizer Toolbox).
* The cartridge port is driven by the core: **remove any game cartridge**.

Not in this version: PS/2 keyboard and mouse, GunCon.

See [Analogizer.md](Analogizer.md) for video modes and controllers, and [docs/video_rotation_yc.md](docs/video_rotation_yc.md) for how rotation and Y/C are built.

## Installation
1. Download `Toaplan68K_Analogizer_<version>.zip` from [Releases](../../releases) and unzip it onto the root of the SD card. Development builds are the `Toaplan68K_Analogizer` artifact of each run in the Actions tab.
2. Make the ROM files with the original **[BAZSET Toaplan68K ROM Builder](https://github.com/bazset/OpenFPGA_BAZSET/raw/refs/heads/main/Toaplan68K/BAZSET_Toaplan68K_ROM_Builder.exe)** (Windows) from your own MAME sets, and choose the SD card root. No ROMs are distributed.
3. Create `analogizer.bin` with **[Analogizer Toolbox](https://github.com/RndMnkIII/AnalogizerToolbox)**.

The ROM files go to `Assets/toaplan68k/common/`, the same folder as the original core: if you already have them, there is nothing to build or copy. Both cores can be installed side by side.

## Releases
The release number is the one of the original core this build is based on. The release date is the day CI made the package.

## Repository layout
| Path | Contents |
|---|---|
| `source/` | Original core sources (see `source/UPSTREAM.txt`). Changed: `core_top.sv` and `ap_core.qsf` of both projects. |
| `docs/` | Technical notes. |
| `analogizer/` | `toaplan.toml` and `snowbros.toml` (configuration), the [modular Analogizer framework](https://github.com/RndMnkIII/Analogizer/tree/main/framework), the generated files and the hookup (`*.svh`). |
| `dist/` | SD card files. |
| `tools/`, `.github/` | Packaging and GitHub Actions. |
| `sim/` | Verilator lint of the top level. |

The core has two bitstreams, each with its own Quartus project and TOML:

| Bitstream | Project | Boards | Clock |
|---|---|---|---|
| `toaplan.rbf_r` | `source/pocket/fpga_a` | Toaplan, Twin Cobra | 70 MHz |
| `snowbros.rbf_r` | `source/pocket/fpga_b` | Snow Bros., SemiCom | 48 MHz |

## Building
GitHub Actions (`.github/workflows/build.yml`) does everything on each push to `main`: lint, both Quartus 17.0 compiles (with resource and timing reports; any timing violation fails the build), and packaging. A release is published only when the file `.github/release-tag` exists (its content is the tag, for example `1.0.0`).

## License and credits
* Arcade core: RodimusFVC. Pocket port: BAZSET, released with permission from RodimusFVC. Chip cores and their licences: [NOTICE.txt](NOTICE.txt).
* Analogizer adapter and framework: @RndMnkIII, GPL-3.0-or-later. Third-party modules keep the terms in their headers; `dualshock_controller.v` (K. Degawa) is free for **non-commercial use only**.

The games and their artwork belong to their respective owners. This project is not affiliated with or endorsed by them.

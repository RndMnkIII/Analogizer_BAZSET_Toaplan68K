# Analog video: rotation and Y/C

## Clocks: the PLL is not reconfigured
| Bitstream | System and DAC clock | Game pixel clock |
|---|---|---|
| `toaplan.rbf_r` | 70 MHz | 7 MHz |
| `snowbros.rbf_r` | 48 MHz | 6 MHz |

Every analog output comes from the system clock, so the CPU and video timing of the game never change:

* **240p native**: the game's own sync and pixel enable.
* **480i / 480p / SVGA**: the system clock divided by an integer (pixel clocks of 14 / 23.3 / 23.3 MHz at 70 MHz and 12 / 24 / 24 MHz at 48 MHz). Sync widths and active area are computed in time units, so the picture keeps its place.
* **Y/C**: the colour subcarrier is made by a 40-bit phase accumulator at the system clock. Its increment (`subcarrier x 2^40 / clock`) and the colour burst window are computed for each bitstream by `analogizer_gen.py` from the TOML.

`tools/check_clocks.py` (run by CI) fails the build if the clocks in the TOML files differ from the PLL settings in `core_top.sv`. If a PLL changes, change the TOML too and everything above is recalculated.

## Frame buffer and rotation
The two PSRAMs, unused by the core, hold the frames: one is written (already transposed when rotating) while the other is read. Delay: one frame. Colour: RGB565. PSRAM load: 65 % (toaplan), 55 % (snowbros). Menu registers: format `0xF7000004`, rotation `0xF7000008`.

## Line rate at 55 to 60 Hz
The framework always drew 525 lines per two fields (480i) or per frame (480p, VGA), locked to the game's frame. At 57.6 Hz that gave 15.1 / 30.2 kHz and at 54.9 Hz 14.4 / 28.8 kHz, outside what many displays accept.

Now `analogizer_timing` takes a nominal tick (`hl`: half a 15.734 kHz line, or a 31.469 kHz line), counts how many fit in one game frame and uses that number, forced odd and never below 525. The extra lines are split above and below the picture. Measured in simulation (`sim/run_timing.py`):

| Refresh | 480i | 480p / SVGA |
|---|---|---|
| 54.9 Hz | 15.73 kHz | 31.45 kHz |
| 57.6 Hz | 15.75 kHz | 31.51 kHz |
| 59.6 Hz | 15.76 kHz | 31.52 kHz |

The HD profile of the framework is not affected.

## What has been checked
* `sim/run_video.py`: every output pixel against its source pixel for 480i, 480p and VGA, not rotated, CW and CCW, with a PSRAM model.
* Y/C is not simulated.
* Nothing here has been tested on a display yet.

Both scripts are in `analogizer/framework/sim/`.

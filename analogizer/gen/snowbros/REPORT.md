# Generation report: toaplan68k_snowbros

- System clock 48.000000 MHz, DAC clock 48.000000 MHz
- Source 256x224; PSRAM latency 4 cycles
- Video: rgbs, rgsb, ypbpr, yc, scandoubler, 480i, 480p, vga; rotation: yes
- SNAC: db15, nes, snes, psx, n64
- Y/C: PHASE_INC NTSC 81994830196, PAL 101558653516, burst [40, 199, 240]

| Mode | div | active pixels | lines | picture (not rotated) | picture (rotated) | PSRAM load |
|---|---|---|---|---|---|---|
| 480i | 4 | 632 | 480 | 632x480 | 356x480 | 55 % |
| 480p | 2 | 640 | 480 | 640x480 | 360x480 | 55 % |
| vga | 2 | 610 | 480 | 610x480 | 343x480 | 55 % |

## Warnings

- dualshock_controller.v (K. Degawa) is freeware for NON-commercial use.
- N64: do not connect N64 pads to cores that do not support them.

# Generation report: toaplan68k_toaplan

- System clock 70.000000 MHz, DAC clock 70.000000 MHz
- Source 320x240; PSRAM latency 6 cycles
- Video: rgbs, rgsb, ypbpr, yc, scandoubler, 480i, 480p, vga; rotation: yes
- SNAC: db15, nes, snes, psx, n64
- Y/C: PHASE_INC NTSC 56225026420, PAL 69640219554, burst [59, 291, 350]

| Mode | div | active pixels | lines | picture (not rotated) | picture (rotated) | PSRAM load |
|---|---|---|---|---|---|---|
| 480i | 5 | 737 | 480 | 737x480 | 415x480 | 65 % |
| 480p | 3 | 622 | 480 | 622x480 | 350x480 | 65 % |
| vga | 3 | 593 | 480 | 593x480 | 334x480 | 65 % |

## Warnings

- The game runs at 57.6 Hz. NTSC is 59.94 Hz: 480i/480p/Y-C inherit that rate and some TVs or capture devices will not accept it.
- dualshock_controller.v (K. Degawa) is freeware for NON-commercial use.
- N64: do not connect N64 pads to cores that do not support them.

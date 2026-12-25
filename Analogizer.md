# Analogizer setup

Remove any game cartridge from the Pocket. The core reads `Assets/analogizer/common/analogizer.bin` at start-up; make it with [Analogizer Toolbox](https://github.com/RndMnkIII/AnalogizerToolbox). Without the file the output is RGBS with no SNAC controller.

## Video
The picture is the one of the arcade board, without frame buffer and without added delay.

| Mode in `analogizer.bin` | Output |
|---|---|
| RGBS, RGsB, YPbPr | 15 kHz, native resolution |
| SVGA scandoubler (scanlines 0/25/50/75 % or HQ2x) | 31 kHz |
| Y/C NTSC or PAL | **not supported**: RGBS is output instead |

For RGsB and YPbPr set the SOG switch to ON.

| Boards | Resolution | Refresh |
|---|---|---|
| Toaplan | 320x240 | about 55 to 58 Hz, depending on the game |
| Twin Cobra | 320x240 | about 55 Hz |
| Snow Bros., SemiCom | 256x224 | about 60 Hz |

The refresh rate is the original one. Most CRTs accept it; some monitors and scalers may not, above all with the scandoubler.

Vertical games appear turned, as the board draws them: use a rotated monitor. There is no rotation on the analog output.

## SNAC controllers
Players 1 and 2. The type comes from `analogizer.bin`; the assignment can be changed in the core menu (**SNAC players**).

| Game action | SNES | NES | N64 |
|---|---|---|---|
| Move | D-pad | D-pad | D-pad |
| Button 1 | A | A | A |
| Button 2 | B | B | B |
| Button 3 | X | - | C-Left |
| Button 4 | Y | - | C-Up |
| Coin | Select | Select | Z |
| Start | Start | Start | Start |
| Player 2 start / Bet | L | - | L |
| Pause | R | - | R |

DB15 and PSX pads are mapped to the same Pocket buttons as in every Analogizer core. PSX needs the A/B switch in position B; the others in position A. Unplug the controllers before changing the SNAC type.

PS/2 keyboard and mouse modes in `analogizer.bin` are ignored by this core.

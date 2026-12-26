# Analogizer setup

Remove any game cartridge from the Pocket. The core reads `Assets/analogizer/common/analogizer.bin` at start-up; make it with [Analogizer Toolbox](https://github.com/RndMnkIII/AnalogizerToolbox). Without the file the output is RGBS with no SNAC controller.

## Video
Without rotation the picture is the one of the arcade board: native resolution and refresh, no frame buffer, no added delay. This is always available.

| Mode in `analogizer.bin` | Native (not rotated) | With rotation |
|---|---|---|
| RGBS, RGsB | 240p, 15 kHz | 480i |
| YPbPr | 240p | 480i, or 480p if chosen in the menu |
| Y/C NTSC or PAL | 240p | 480i |
| SVGA (scanlines 0/25/50/75 % or HQ2x) | scandoubler, 31 kHz | 640x480 frame buffer |

For RGsB and YPbPr set the SOG switch to ON.

### Core menu
* **Analog format**: Native 240p, 480i, 480p (YPbPr) or SVGA 640x480. 480p applies only to YPbPr and SVGA 640x480 only to SVGA.
* **Analog rotate**: Off, 90 CW or 90 CCW. Choosing a rotation switches by itself to the mode of the table above. Set it back to Off (and the format to Native 240p) to return to the native picture.

Rotation only affects the analog output, adds one frame of delay and scales the picture without filtering. Rotated in SVGA the scanlines work, HQ2x does not.

### Refresh rates
| Boards | Resolution | Refresh |
|---|---|---|
| Toaplan | 320x240 | about 55 to 58 Hz, depending on the game |
| Twin Cobra | 320x240 | about 55 Hz |
| Snow Bros., SemiCom | 256x224 | about 60 Hz |

Every mode keeps the refresh rate of the game. In 480i, 480p and SVGA the line rate stays at its standard value (15.7 or 31.5 kHz) and the number of lines changes instead. Some TVs and monitors may still refuse 55 Hz, above all in 480p and SVGA.

## SNAC controllers
Players 1 and 2. The type and the assignment come from `analogizer.bin` (Analogizer Toolbox). With two SNAC controllers choose **Ports 1,2 to P1,P2** (or swapped, or **Ports 1-4 to P1-P4**). **Port 1 to P1** and **Port 1 to P2** use only the first controller.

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

The analog stick also moves: the **N64** stick and the **left stick** of a PSX pad, with the type set to PSX or to PSX analog. A direction counts from about half of the stick's travel.

DB15 and PSX pads are mapped to the same Pocket buttons as in every Analogizer core. PSX needs the A/B switch in position B; the others in position A. Unplug the controllers before changing the SNAC type.

PS/2 keyboard and mouse modes in `analogizer.bin` are ignored by this core.

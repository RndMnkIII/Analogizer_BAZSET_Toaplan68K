#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Line rate of the frame buffer raster for every clock and refresh of this core."""
import subprocess
import sys
from pathlib import Path

FW = Path(__file__).resolve().parent.parent
obj = FW / "build/obj_timing"
obj.mkdir(parents=True, exist_ok=True)
r = subprocess.run(["verilator", "--binary", "--timing", "-j", "2", "-Wno-fatal", "--top-module", "tb",
                    "-Mdir", str(obj), str(FW / "sim/tb_timing.sv"), str(FW / "rtl/video/analogizer_timing.sv")],
                   capture_output=True, text=True)
if r.returncode:
    sys.exit(r.stdout + r.stderr)
failed = 0
for clk, rates in ((70_000_000, (54.9, 55.1, 57.6, 59.6)), (48_000_000, (57.5, 59.6, 60.0))):
    print(f"clk {clk / 1e6:g} MHz", flush=True)
    for il, line in ((1, 1 / 15734.264 / 2), (0, 1 / 31468.53)):
        for fps in rates:
            args = [f"+flen={round(clk / fps)}", f"+il={il}", f"+hl={round(line * clk)}", f"+f={clk}"]
            out = subprocess.run([str(obj / "Vtb"), *args], capture_output=True, text=True)
            print("\n".join(x for x in out.stdout.splitlines() if x.startswith("  il=")), flush=True)
            failed += out.returncode != 0
sys.exit(1 if failed else 0)

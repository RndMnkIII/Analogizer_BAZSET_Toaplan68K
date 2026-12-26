#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""The clocks in analogizer/*.toml must be the PLL outputs of each core_top.sv.

The generator derives the Y/C subcarrier, the 480i/480p/VGA pixel dividers and
the line lengths from them: if a PLL changes, the TOML has to change with it.
"""
import re
import sys
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
failed = 0
for name, project in (("toaplan", "fpga_a"), ("snowbros", "fpga_b")):
    top = (ROOT / "source/pocket" / project / "core/core_top.sv").read_text()
    pll = top[:top.index(") sys_pll (")]
    pll = pll[pll.rindex("altera_pll #("):]
    mhz = [float(v) for v in re.findall(r'\.output_clock_frequency[01]\("([0-9.]+) MHz"\)', pll)]
    cfg = tomllib.loads((ROOT / "analogizer" / f"{name}.toml").read_text())
    want = (cfg["core"]["sys_clock_hz"], cfg["game"]["pixel_clock_hz"])
    got = tuple(round(v * 1e6) for v in mhz)
    ok = got == want
    failed += not ok
    print(f"{name}: PLL {got}, TOML {want}: {'ok' if ok else 'MISMATCH'}")
sys.exit(1 if failed else 0)

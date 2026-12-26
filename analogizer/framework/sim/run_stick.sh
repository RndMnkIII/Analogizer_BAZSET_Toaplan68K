#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Sticks as d-pad, with the module generated from analogizer/toaplan.toml.
set -e
cd "$(dirname "$0")/.."
d=$PWD/build/stick
mkdir -p "$d"
python3 tools/analogizer_gen.py ../toaplan.toml -o "$d" >/dev/null 2>&1
files=$(grep -o '"[^"]*"\]' "$d/analogizer.qip" | tr -d '"]' | grep -v -e 'vhd$' -e 'sdc$' -e 'yc_out_legacy' | sed "s|^|$d/|")
verilator --binary --timing -j 2 -Wno-fatal -Wno-WIDTH -Wno-BLKANDNBLK -Wno-TIMESCALEMOD -Wno-DECLFILENAME \
    -Wno-PROCASSWIRE -Wno-PINMISSING --top-module tb -Mdir "$d/obj" sim/tb_stick.sv ../../sim/stubs/stubs.sv $files \
    > "$d/verilator.log" 2>&1 || { cat "$d/verilator.log"; exit 1; }
"$d/obj/Vtb"

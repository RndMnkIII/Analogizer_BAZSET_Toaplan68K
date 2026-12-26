#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Pads (sticks as d-pad, player assignment), with the module generated from analogizer/toaplan.toml.
set -e
cd "$(dirname "$0")/.."
d=$PWD/build/stick
mkdir -p "$d"
python3 tools/analogizer_gen.py ../toaplan.toml -o "$d" >/dev/null 2>&1
files=$(grep -o '"[^"]*"\]' "$d/analogizer.qip" | tr -d '"]' | grep -v -e 'vhd$' -e 'sdc$' -e 'yc_out_legacy' | sed "s|^|$d/|")
for tb in stick assign; do
verilator --binary --timing -j 2 -Wno-fatal -Wno-WIDTH -Wno-BLKANDNBLK -Wno-TIMESCALEMOD -Wno-DECLFILENAME \
    -Wno-PROCASSWIRE -Wno-PINMISSING --top-module tb -Mdir "$d/obj_$tb" sim/tb_$tb.sv ../../sim/stubs/stubs.sv $files \
    > "$d/verilator_$tb.log" 2>&1 || { cat "$d/verilator_$tb.log"; exit 1; }
"$d/obj_$tb/Vtb"
done

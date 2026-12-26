#!/bin/sh
# Verilator --lint-only of core_top (Pocket top level + Analogizer hookup) for both
# bitstreams. The arcade boards, the Y/C encoder and Altera primitives are stubs
# (sim/stubs). Quartus does the real check.
set -e
cd "$(dirname "$0")/.."
python3 tools/check_clocks.py
for cfg in toaplan:fpga_a snowbros:fpga_b; do
    name=${cfg%:*}; prj=source/pocket/${cfg#*:}
    gen=analogizer/gen/$name
    python3 analogizer/framework/tools/analogizer_gen.py analogizer/$name.toml -o $gen >/dev/null 2>&1
    files=$(grep -o '"[^"]*"\]' $gen/analogizer.qip | tr -d '"]' | grep -v -e 'sdc$' -e 'yc_out_legacy' | sed "s|^|$gen/|")
    echo "lint $name"
    verilator --lint-only --timing -Wno-fatal -Wno-WIDTH -Wno-BLKANDNBLK -Wno-TIMESCALEMOD \
        -Wno-DECLFILENAME -Wno-PROCASSWIRE -Wno-PINMISSING -Wno-MODDUP \
        -Ianalogizer -Isource/src --top-module core_top \
        sim/stubs/stubs.sv $files \
        $prj/core/core_top.sv source/pocket/fpga_a/apf/common.v $prj/core/core_bridge_cmd.v $prj/core/ddram_sdram.sv \
        source/src/rtl/mister_custom/controllers.sv source/src/rtl/ram_rom/ddr_rom.sv \
        > /tmp/lint_$name.log 2>&1 || { cat /tmp/lint_$name.log; exit 1; }
    grep -E '^%Warning.*(analogizer|core_top)' /tmp/lint_$name.log | grep -v '/vendor/' || true
done

#!/bin/sh
# Rebuild the Verilog netlist from the KiCad netlist, then run the test at all three delay corners.
# Needs Icarus Verilog (iverilog, vvp) and Python 3.
set -e
cd "$(dirname "$0")"
python3 gen_verilog.py Register-Module.net .
for c in MIN TYP MAX; do
  iverilog -g2012 -DCORNER_$c -I chips -o sim_$c.vvp chips/ac_drv.v chips/ac377.v chips/ac245.v chips/ac138.v register_module.v tb_register_module.v
  echo "== $c delays"
  vvp -n sim_$c.vvp +NCYC=${NCYC:-20000} | grep -v "finish called"
done

#!/bin/sh
# Astable NE555 simulation at the PDK corners (ngspice + gf180mcuD models), the 5 corners run in parallel.
# Usage: PDK_ROOT=~/pdk PDK=gf180mcuD sh run_corners.sh
: "${PDK_ROOT:=$HOME/pdk}"; : "${PDK:=gf180mcuD}"
mkdir -p out
M=$PDK_ROOT/$PDK/libs.tech/ngspice
CORNERS="tt:typical:res_typical:3.3:27 ss:ss:res_ss:3.0:125 ff:ff:res_ff:3.6:-40 tt:typical:res_typical:3.0:27 tt:typical:res_typical:3.6:27"
for c in $CORNERS; do
  IFS=: read -r k mos res vdd temp <<END
$c
END
  name=${k}_${vdd}V_${temp}C
  half=$(echo "$vdd/2" | bc -l)
  sed -e "s#@MODELS@#$M#g" -e "s#@CORNER@#$mos#" -e "s#@RES@#$res#" -e "s#@VDD@#$vdd#" -e "s#@TEMP@#$temp#" \
      -e "s#@NAME@#$name#" -e "s#@NETLIST@#$(cd .. && pwd)/layout/ne555_full_lvs.spice#" -e "s#@HALF@#$half#" ne555_astable_template.spice > out/tb_$name.spice
  ngspice -b out/tb_$name.spice > out/log_$name.txt 2>&1 &
done
wait
for c in $CORNERS; do
  IFS=: read -r k mos res vdd temp <<END
$c
END
  name=${k}_${vdd}V_${temp}C
  grep -E "^(period|freq|duty|idd|vc_hi|vc_lo) " out/log_$name.txt | sed "s/^/$name /"
done

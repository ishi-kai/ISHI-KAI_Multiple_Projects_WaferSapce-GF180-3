#!/bin/bash
export PATH="$HOME/tools/openEMS/bin:$PATH"
export LD_LIBRARY_PATH="$HOME/tools/openEMS/lib:$LD_LIBRARY_PATH"
PY="$HOME/tools/openEMS/venv/bin/python3"
O=/home/noritsuna/GPS/inductor/gps_vco_ind/teg_l9_os/em
cd $O
$PY $HOME/GPS/inductor/sim_openems.py $O/teg_l9os_L9_refplane_align.json --mode 2port --metal-option 11k --f-stop 20 --f-target 3.143 --mesh-cell 2.0 --nr-ts 250000 --threads 6 --out-dir $O --tag teg_l9os_L9_refplane_align_11k_2port > $O/em_align_11k_2port.log 2>&1
echo "rc=$?" >> $O/em_align_11k_2port.log

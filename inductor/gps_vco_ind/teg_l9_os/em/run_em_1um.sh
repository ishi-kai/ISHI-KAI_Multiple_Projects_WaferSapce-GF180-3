#!/bin/bash
# 1 um mesh reference runs of L9 cut at the reference plane, two mesh origins (x0 = -198.0 / -199.2 um).
# Runs one after the other (two at once share memory bandwidth and are slower overall).
# dt is 0.705x the 2 um runs, so 360k steps cover the same physical time as 250k steps there.
export PATH="$HOME/tools/openEMS/bin:$PATH"
export LD_LIBRARY_PATH="$HOME/tools/openEMS/lib:$LD_LIBRARY_PATH"
PY="$HOME/tools/openEMS/venv/bin/python3"
O=/home/noritsuna/GPS/inductor/gps_vco_ind/teg_l9_os/em
cd $O
run(){ $PY $HOME/GPS/inductor/sim_openems.py $O/$1.json --mode 2port --metal-option 11k --f-stop 20 --f-target 3.143 --mesh-cell 1.0 --nr-ts 360000 --threads 12 --out-dir $O --tag $2 > $O/$2.log 2>&1; echo "rc=$?" >> $O/$2.log; }
run teg_l9os_L9_refplane_align teg_l9os_L9_refplane_align_11k_2port_1um
run teg_l9os_L9_refplane       teg_l9os_L9_refplane_11k_2port_1um

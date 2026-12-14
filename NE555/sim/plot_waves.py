#!/usr/bin/env python3
"""Plot the NE555 astable waveforms written by run_corners.sh (out/wave_*.txt)."""
import glob, os
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

HERE = os.path.dirname(os.path.abspath(__file__))
files = sorted(glob.glob(os.path.join(HERE, 'out', 'wave_*.txt')))
fig, axes = plt.subplots(len(files), 1, figsize=(9, 2.2 * len(files)), sharex=True)
for ax, f in zip(np.atleast_1d(axes), files):
    d = np.loadtxt(f)
    t = d[:, 0] * 1e3
    ax.plot(t, d[:, 1], label='OUT', lw=1.0)
    ax.plot(t, d[:, 3], label='THRESH = TRIG (timing capacitor)', lw=1.0)
    ax.set_ylabel('V')
    ax.set_title(os.path.basename(f)[5:-4].replace('_', '  '), fontsize=9)
    ax.grid(alpha=0.3)
np.atleast_1d(axes)[0].legend(loc='upper right', fontsize=8)
np.atleast_1d(axes)[-1].set_xlabel('time (ms)')
fig.suptitle('ne555_core astable, R1 = R2 = 10 kOhm, C = 10 nF (schematic netlist, gf180mcuD models)', fontsize=10)
fig.tight_layout()
fig.savefig(os.path.join(HERE, '..', 'images', 'ne555_astable_corners.png'), dpi=100)

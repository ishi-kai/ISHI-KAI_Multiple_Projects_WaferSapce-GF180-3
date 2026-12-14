# Layout figure of the GPS LC-VCO inductor: full view, lower-metal shunt, north crossover + CT zoom
import sys, klayout.db as db, matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon
f, out = sys.argv[1], sys.argv[2]
ly = db.Layout(); ly.read(f); t = ly.top_cells()[0]; dbu = ly.dbu
def reg(l, d):
    li = ly.find_layer(l, d)
    return db.Region(t.begin_shapes_rec(li)).merged() if li is not None else db.Region()
L = {'M5': reg(81, 0), 'M4': reg(46, 0), 'M3': reg(42, 0), 'M2': reg(36, 0), 'M1': reg(34, 0),
     'V4': reg(41, 0), 'V3': reg(40, 0), 'MK': reg(151, 5)}
sty = {'M1': ('#9467bd', .30), 'M2': ('#17becf', .35), 'M3': ('#2ca02c', .55), 'M4': ('#1f77b4', .55),
       'M5': ('#d4a017', .55), 'V3': ('#d62728', .9), 'V4': ('k', .9)}
def draw(ax, layers, win=None, title=''):
    for k in layers:
        c, a = sty[k]
        r = L[k] if k not in ('V3', 'V4') else L[k].sized(int(0.3 / dbu)).merged()
        for p in r.each():
            pts = [(q.x * dbu, q.y * dbu) for q in p.to_simple_polygon().each_point()]
            ax.add_patch(Polygon(pts, fc=c, ec='k', lw=0.2, alpha=a))
    b = L['MK'].bbox().to_dtype(dbu)
    ax.add_patch(Polygon([(b.left, b.bottom), (b.right, b.bottom), (b.right, b.top), (b.left, b.top)], fill=False, ec='r', ls='--', lw=1))
    if win: ax.set_xlim(win[0], win[1]); ax.set_ylim(win[2], win[3])
    else: ax.set_xlim(b.left - 5, b.right + 5); ax.set_ylim(b.bottom - 5, b.top + 5)
    ax.set_aspect('equal'); ax.grid(alpha=.3); ax.set_title(title, fontsize=10); ax.set_xlabel('x [um]'); ax.set_ylabel('y [um]')
fig, axs = plt.subplots(1, 3, figsize=(21, 7.5))
draw(axs[0], ['M1', 'M2', 'M3', 'M4', 'M5'], title='gps_vco_ind: all metals (IND_MK = red dashed)')
draw(axs[1], ['M3', 'M4', 'V3'], title='Metal4 / Metal3 shunt + Via3 (Via4 on the same flats)')
draw(axs[2], ['M3', 'M4', 'M5', 'V4', 'V3'], win=(-70, 70, 60, 190), title='North crossovers + CT bridge (zoom)')
from matplotlib.patches import Patch
axs[0].legend(handles=[Patch(fc=sty[k][0], alpha=sty[k][1], label=k) for k in ('M5', 'M4', 'M3', 'M2', 'M1', 'V4', 'V3')], loc='upper right', fontsize=8)
plt.tight_layout(); plt.savefig(out, dpi=90)

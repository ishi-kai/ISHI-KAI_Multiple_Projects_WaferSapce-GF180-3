# Overview of the new TEG (gps_vco_ind = L9 vs L3): no_guard / with_guard_open / with_guard_closed
import sys, os, klayout.db as db, matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon, Patch
root, out = sys.argv[1], sys.argv[2]
sty = [((34, 0), '#9467bd', .30, 'M1'), ((42, 0), '#2ca02c', .55, 'M3'), ((46, 0), '#1f77b4', .55, 'M4'),
       ((81, 0), '#d4a017', .45, 'M5'), ((37, 0), 'none', 1, 'Pad')]
fig, axs = plt.subplots(3, 1, figsize=(13, 27))
for ax, v in zip(axs, ['no_guard', 'with_guard_open', 'with_guard_closed']):
    f = [x for x in os.listdir(os.path.join(root, v)) if x.endswith('.gds')][0]
    ly = db.Layout(); ly.read(os.path.join(root, v, f)); t = ly.top_cell(); dbu = ly.dbu
    for (l, d), c, a, n in sty:
        li = ly.find_layer(l, d)
        if li is None: continue
        for p in db.Region(t.begin_shapes_rec(li)).merged().each():
            pts = [(q.x * dbu, q.y * dbu) for q in p.to_simple_polygon().each_point()]
            ax.add_patch(Polygon(pts, fc=c, ec='r' if n == 'Pad' else 'k', lw=0.8 if n == 'Pad' else 0.2, alpha=a))
    for txt in t.each_shape(ly.find_layer(81, 10)) if ly.find_layer(81, 10) is not None else []:
        pass
    b = t.bbox().to_dtype(dbu)
    ax.set_xlim(b.left, b.right); ax.set_ylim(b.bottom, b.top); ax.set_aspect('equal'); ax.grid(alpha=.3)
    ax.set_title(f'{f}  ({b.width():.1f} x {b.height():.1f} um)   pads: VSS, L9_P1, L9_P2, L9_CT, L3_P1, L3_P2, L3_CT', fontsize=10)
axs[0].legend(handles=[Patch(fc=c, alpha=a, label=n) for _, c, a, n in sty[:-1]] + [Patch(fc='none', ec='r', label='Pad opening')], loc='upper right')
fig.tight_layout(); fig.savefig(out, dpi=110)

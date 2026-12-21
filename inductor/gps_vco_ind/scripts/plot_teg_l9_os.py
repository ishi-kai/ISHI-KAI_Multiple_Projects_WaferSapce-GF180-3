# Layout figure of the L9 + Open + Short TEG: full view and the three reference-plane regions
import sys, json, klayout.db as db, matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon, Patch
f, js, out = sys.argv[1], sys.argv[2], sys.argv[3]
info = json.load(open(js))
ly = db.Layout(); ly.read(f); t = ly.top_cell(); dbu = ly.dbu
sty = [((34, 0), '#9467bd', .30, 'M1'), ((42, 0), '#2ca02c', .55, 'M3'), ((46, 0), '#1f77b4', .55, 'M4'),
       ((81, 0), '#d4a017', .45, 'M5'), ((41, 0), 'k', .8, 'Via4'), ((37, 0), 'none', 1, 'Pad')]
regs = {}
for (l, d), c, a, n in sty:
    li = ly.find_layer(l, d)
    r = db.Region(t.begin_shapes_rec(li)).merged() if li is not None else db.Region()
    regs[n] = r.sized(300).merged() if n == 'Via4' else r
def draw(ax, win=None, title=''):
    for (l, d), c, a, n in sty:
        if win is None and n == 'Via4': continue
        for p in regs[n].each():
            pts = [(q.x * dbu, q.y * dbu) for q in p.to_simple_polygon().each_point()]
            ax.add_patch(Polygon(pts, fc=c, ec='r' if n == 'Pad' else 'k', lw=0.8 if n == 'Pad' else 0.2, alpha=a))
    b = t.bbox().to_dtype(dbu)
    if win: ax.set_xlim(win[0], win[1]); ax.set_ylim(win[2], win[3])
    else: ax.set_xlim(b.left, b.right); ax.set_ylim(b.bottom, b.top)
    ax.axhline(info['ref_plane_y_um'], color='m', ls='--', lw=1)
    ax.set_aspect('equal'); ax.grid(alpha=.3); ax.set_title(title, fontsize=10)
fig = plt.figure(figsize=(16, 17))
ax0 = fig.add_axes([0.05, 0.36, 0.9, 0.6])
draw(ax0, title=f"{info['name']}  ({info['size_um'][0]} x {info['size_um'][1]} um)   pads: " + ', '.join(p['pin'] for p in info['pads']) + "   (magenta = reference plane)")
y0 = info['ref_plane_y_um']
for i, (k, cx) in enumerate(info['pair_center_x_um'].items()):
    ax = fig.add_axes([0.05 + i * 0.31, 0.03, 0.28, 0.3])
    draw(ax, win=(cx - 65, cx + 65, y0 - 120, y0 + 45), title=f'{k}: pads + M4 feed up to the reference plane')
ax0.legend(handles=[Patch(fc=c, alpha=a, label=n) for _, c, a, n in sty[:-1]] + [Patch(fc='none', ec='r', label='Pad opening')], loc='upper right')
fig.savefig(out, dpi=100)

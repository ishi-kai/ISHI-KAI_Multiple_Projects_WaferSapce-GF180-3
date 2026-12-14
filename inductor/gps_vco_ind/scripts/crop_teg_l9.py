# Crop L9 out of the new 7-pad TEG (open guard) at the Open/Short reference plane for EM.
# Keeps the coil, its M1-M5 guard, the CT route (open at the cut, as the CT pad is left open in S-parameter
# measurement), the VSS trunk stub and guard bridge stub, i.e. everything that stays after ideal Open/Short de-embedding.
import json, os, klayout.db as db
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.abspath(os.path.join(HERE, '..'))
src = os.path.join(ROOT, 'teg/with_guard_open/teg7p_pair5_L9_L3_gr_open.gds')
man = json.load(open(os.path.join(ROOT, 'teg/teg_gps_vco_ind_manifest.json')))['with_guard_open']
dx = man['pads'][0]['center_um'][0] + 300.0; dy = man['pads'][0]['center_um'][1]   # pre-shift -> final offset
cx, cy = -200.0 + dx, 257.0 + dy        # L9 coil centre in the TEG file (um)
y_ref = 68.0 + dy                        # Open/Short reference plane in the TEG file (um)
x_cut = 0.0 + dx + 20.0                  # just east of the A_CT column (x = 0 pre-shift) -> excludes DUT B
ly = db.Layout(); ly.read(src); t = ly.top_cell(); dbu = ly.dbu
out = db.Layout(); out.dbu = dbu; oc = out.create_cell('teg_L9_refplane')
win = db.Region(db.DBox(-1, y_ref, x_cut, 1e4).to_itype(dbu))
tr = db.ICplxTrans(1.0, 0, False, db.DVector(-cx, -cy) * (1 / dbu))
for li in ly.layer_indexes():
    r = db.Region(t.begin_shapes_rec(li)).merged() & win
    if r.is_empty(): continue
    oc.shapes(out.layer(ly.get_info(li))).insert(r.transformed(tr))
gds = os.path.join(ROOT, 'teg/em/teg_L9_refplane.gds'); out.write(gds)
meta = json.load(open(os.path.join(ROOT, 'gds/gps_vco_ind.json')))
bb = oc.bbox().to_dtype(dbu)
yr = y_ref - cy
meta.update(cell_name='teg_L9_refplane', gds_path=gds, feed_len_um=round(-yr - 128.0, 3),
            bbox_um=[round(bb.left, 3), round(bb.bottom, 3), round(bb.right, 3), round(bb.top, 3)])
meta['ports_um']['P1']['box'] = [-17.0, yr, -3.0, yr + 2.0]
meta['ports_um']['P2']['box'] = [3.0, yr, 17.0, yr + 2.0]
meta['ports_um'].pop('CT', None)    # CT left open (no port) in the 2-port measurement
json.dump(meta, open(os.path.join(ROOT, 'teg/em/teg_L9_refplane.json'), 'w'), indent=2)
print('centre', cx, cy, 'ref', y_ref, 'bbox', bb, 'ports y', yr)

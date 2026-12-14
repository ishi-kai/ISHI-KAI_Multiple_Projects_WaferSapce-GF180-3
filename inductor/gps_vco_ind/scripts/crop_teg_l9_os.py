# Cut L9 out of teg7p_L9_open_short_gr_open.gds at the Open/Short reference plane (EM prediction of the
# de-embedded measurement). Keeps the coil, the open guard, the CT stub (open) and 20 um of the VSS bus.
import json, os, klayout.db as db
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.abspath(os.path.join(HERE, '..'))
d = os.path.join(ROOT, 'teg_l9_os'); info = json.load(open(os.path.join(d, 'teg7p_L9_open_short_gr_open.json')))
cx, cy = info['L9']['coil_center_um']; y_ref = info['ref_plane_y_um']
ly = db.Layout(); ly.read(os.path.join(d, 'teg7p_L9_open_short_gr_open.gds')); t = ly.top_cell(); dbu = ly.dbu
out = db.Layout(); out.dbu = dbu; oc = out.create_cell('teg_l9os_L9_refplane')
win = db.Region(db.DBox(cx - 200, y_ref, cx + 193, 1e4).to_itype(dbu))
tr = db.ICplxTrans(1.0, 0, False, db.DVector(-cx, -cy) * (1 / dbu))
for li in ly.layer_indexes():
    r = db.Region(t.begin_shapes_rec(li)).merged() & win
    if not r.is_empty():
        oc.shapes(out.layer(ly.get_info(li))).insert(r.transformed(tr))
os.makedirs(os.path.join(d, 'em'), exist_ok=True)
gds = os.path.join(d, 'em', 'teg_l9os_L9_refplane.gds'); out.write(gds)
meta = json.load(open(os.path.join(ROOT, 'gds/gps_vco_ind.json')))
bb = oc.bbox().to_dtype(dbu); yr = round(y_ref - cy, 3)
meta.update(cell_name='teg_l9os_L9_refplane', gds_path=gds, feed_len_um=round(-yr - 128.0, 3),
            bbox_um=[round(bb.left, 3), round(bb.bottom, 3), round(bb.right, 3), round(bb.top, 3)])
meta['ports_um']['P1']['box'] = [-17.0, yr, -3.0, yr + 2.0]
meta['ports_um']['P2']['box'] = [3.0, yr, 17.0, yr + 2.0]
meta['ports_um'].pop('CT', None)
json.dump(meta, open(os.path.join(d, 'em', 'teg_l9os_L9_refplane.json'), 'w'), indent=2)
print('bbox', bb, 'ports y', yr)

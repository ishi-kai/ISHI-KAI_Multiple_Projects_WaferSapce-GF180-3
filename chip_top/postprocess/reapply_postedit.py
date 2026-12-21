# Re-apply Gemini's post-LibreLane hand edits to a fresh LibreLane GDS:
#   * cell VDD_VSS_CON (M1..M5 + via stack, 60 cuts per via layer) placed r270 @ (376, 545.14) [#72 VDD_BB pad]
#     and r90 @ (1560, 1384.86) [#15 VDD_555 pad]
#   * the two Metal5 polygons at chip_top that are in the release GDS but not in the LibreLane GDS
# usage: python3 reapply_postedit.py librelane.gds release_with_edits.gds librelane_ref.gds out.gds
import klayout.db as db, sys
new_p, rel_p, ref_p, out_p = sys.argv[1:5]
N = db.Layout(); N.read(new_p); tn = N.top_cell()
R = db.Layout(); R.read(rel_p); tr = R.top_cell()
F = db.Layout(); F.read(ref_p); tf = F.top_cell()
assert N.dbu == R.dbu == F.dbu
# 1. VDD_VSS_CON
assert N.cell("VDD_VSS_CON") is None
src = R.cell("VDD_VSS_CON")
dst = N.create_cell("VDD_VSS_CON")
for li in R.layer_indexes():
    if src.shapes(li).is_empty(): continue
    lj = N.layer(R.get_info(li))
    dst.shapes(lj).insert(src.shapes(li))
n = 0
for i in tr.each_inst():
    if i.cell.name == "VDD_VSS_CON":
        tn.insert(db.CellInstArray(dst.cell_index(), i.trans)); n += 1
        print("placed VDD_VSS_CON", i.trans)
assert n == 2
# 2. the extra Metal5 polygons (release minus LibreLane reference, at top level only)
lr = R.layer(81, 0); lf = F.layer(81, 0); ln = N.layer(81, 0)
ref = db.Region(tf.shapes(lf))
k = 0
for s in tr.shapes(lr).each():
    p = db.Region(s.polygon)
    if (p - ref).area() > 0:
        tn.shapes(ln).insert(s.polygon); k += 1
        print("added M5", s.polygon.bbox().to_dtype(R.dbu))
assert k == 2
N.write(out_p)
print("wrote", out_p)
